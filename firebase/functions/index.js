const functions = require('firebase-functions');
const admin = require('firebase-admin');
const nodemailer = require('nodemailer');

// Initialize Firebase Admin SDK
admin.initializeApp();

// Send notification to all users
exports.sendNotificationToAllUsers = functions.https.onCall(async (data, context) => {
  // Verify that the user is authenticated and is an admin
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'User must be authenticated');
  }

  // Check if user is admin
  const userDoc = await admin.firestore().collection('users').doc(context.auth.uid).get();
  if (!userDoc.exists || userDoc.data().type !== 'admin') {
    throw new functions.https.HttpsError('permission-denied', 'Only admins can send notifications');
  }

  const { title, body, data: notificationData } = data;

  if (!title || !body) {
    throw new functions.https.HttpsError('invalid-argument', 'Title and body are required');
  }

  try {
    // Get all users with FCM tokens
    const usersSnapshot = await admin.firestore()
      .collection('users')
      .where('fcmToken', '!=', null)
      .get();

    if (usersSnapshot.empty) {
      return { success: true, message: 'No users with FCM tokens found' };
    }

    const tokens = [];
    const batch = admin.firestore().batch();

    usersSnapshot.forEach((doc) => {
      const userData = doc.data();
      if (userData.fcmToken) {
        tokens.push(userData.fcmToken);
      }
    });

    if (tokens.length === 0) {
      return { success: true, message: 'No valid FCM tokens found' };
    }

    // Send notification to all tokens
    const message = {
      notification: {
        title: title,
        body: body,
      },
      data: {
        type: 'admin_notification',
        timestamp: new Date().toISOString(),
        ...notificationData,
      },
      tokens: tokens,
    };

    const response = await admin.messaging().sendMulticast(message);

    // Log the notification
    await admin.firestore().collection('notifications').add({
      title: title,
      body: body,
      data: notificationData,
      sentBy: context.auth.uid,
      sentAt: admin.firestore.FieldValue.serverTimestamp(),
      recipients: tokens.length,
      successCount: response.successCount,
      failureCount: response.failureCount,
    });

    return {
      success: true,
      message: `Notification sent to ${response.successCount} users`,
      successCount: response.successCount,
      failureCount: response.failureCount,
    };
  } catch (error) {
    console.error('Error sending notification:', error);
    throw new functions.https.HttpsError('internal', 'Failed to send notification');
  }
});

// Send notification to specific user
exports.sendNotificationToUser = functions.https.onCall(async (data, context) => {
  // Verify that the user is authenticated and is an admin
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'User must be authenticated');
  }

  // Check if user is admin
  const userDoc = await admin.firestore().collection('users').doc(context.auth.uid).get();
  if (!userDoc.exists || userDoc.data().type !== 'admin') {
    throw new functions.https.HttpsError('permission-denied', 'Only admins can send notifications');
  }

  const { userId, title, body, data: notificationData } = data;

  if (!userId || !title || !body) {
    throw new functions.https.HttpsError('invalid-argument', 'UserId, title and body are required');
  }

  try {
    // Get the target user's FCM token
    const targetUserDoc = await admin.firestore().collection('users').doc(userId).get();
    
    if (!targetUserDoc.exists) {
      throw new functions.https.HttpsError('not-found', 'Target user not found');
    }

    const targetUserData = targetUserDoc.data();
    if (!targetUserData.fcmToken) {
      throw new functions.https.HttpsError('failed-precondition', 'Target user has no FCM token');
    }

    // Send notification to the specific user
    const message = {
      notification: {
        title: title,
        body: body,
      },
      data: {
        type: 'admin_notification',
        timestamp: new Date().toISOString(),
        ...notificationData,
      },
      token: targetUserData.fcmToken,
    };

    const response = await admin.messaging().send(message);

    // Log the notification
    await admin.firestore().collection('notifications').add({
      title: title,
      body: body,
      data: notificationData,
      sentBy: context.auth.uid,
      sentTo: userId,
      sentAt: admin.firestore.FieldValue.serverTimestamp(),
      messageId: response,
    });

    return {
      success: true,
      message: 'Notification sent successfully',
      messageId: response,
    };
  } catch (error) {
    console.error('Error sending notification to user:', error);
    throw new functions.https.HttpsError('internal', 'Failed to send notification');
  }
});

// Send notification when contract is registered
exports.onContractRegistered = functions.firestore
  .document('registeredDeceasedUser/{docId}')
  .onCreate(async (snap, context) => {
    const data = snap.data();
    
    try {
      // Get the user who registered the contract
      const userDoc = await admin.firestore().collection('users').doc(data.userID).get();
      
      if (!userDoc.exists || !userDoc.data().fcmToken) {
        return null;
      }

      const userData = userDoc.data();
      
      // Send notification to the user
      const message = {
        notification: {
          title: 'Contract Registered Successfully',
          body: `You have successfully registered ${data.registeredDeceased} in the cemetery system.`,
        },
        data: {
          type: 'contract_registered',
          contractId: data.contractID,
          deceasedName: data.registeredDeceased,
          timestamp: new Date().toISOString(),
        },
        token: userData.fcmToken,
      };

      await admin.messaging().send(message);
      
      console.log('Notification sent for contract registration:', data.contractID);
    } catch (error) {
      console.error('Error sending contract registration notification:', error);
    }
  });

// Send notification when payment is made
exports.onPaymentMade = functions.firestore
  .document('transactions/{docId}')
  .onCreate(async (snap, context) => {
    const data = snap.data();
    
    try {
      // Get the user who made the payment
      const userDoc = await admin.firestore().collection('users').doc(data.uID).get();
      
      if (!userDoc.exists || !userDoc.data().fcmToken) {
        return null;
      }

      const userData = userDoc.data();
      
      // Send notification to the user
      const message = {
        notification: {
          title: 'Payment Confirmed',
          body: `Your payment of ₱${data.amount} has been processed successfully.`,
        },
        data: {
          type: 'payment_confirmed',
          transactionId: context.params.docId,
          amount: data.amount.toString(),
          timestamp: new Date().toISOString(),
        },
        token: userData.fcmToken,
      };

      await admin.messaging().send(message);
      
      console.log('Notification sent for payment:', context.params.docId);
    } catch (error) {
      console.error('Error sending payment notification:', error);
    }
  });

// AI Chat Support - Get Contract Data
exports.getContractDataForAI = functions.https.onCall(async (data, context) => {
  try {
    // Get all contracts
    const contractsSnapshot = await admin.firestore().collection('contract').get();
    
    const contracts = [];
    contractsSnapshot.forEach((doc) => {
      const contractData = doc.data();
      contracts.push({
        id: doc.id,
        contractID: contractData.contractID,
        tombLocation: contractData.tombLocation,
        amount: contractData.amount,
        leessee: contractData.leessee,
        status: contractData.status,
        type: contractData.type,
        dateIssued: contractData.dateIssued,
        dateEffective: contractData.dateEffective,
        dateofexpiration: contractData.dateofexpiration,
        contractstatus: contractData.contractstatus,
        years: contractData.years,
        balance: contractData.balance,
        latestApplicant: contractData.latestApplicant,
        street: contractData.street,
        measurement: contractData.measurement,
        registered: contractData.registered
      });
    });

    return {
      success: true,
      contracts: contracts,
      totalContracts: contracts.length,
      activeContracts: contracts.filter(c => c.contractstatus === 'Active').length,
      expiredContracts: contracts.filter(c => c.contractstatus === 'Expired').length,
      timestamp: new Date().toISOString()
    };
  } catch (error) {
    console.error('Error fetching contract data for AI:', error);
    throw new functions.https.HttpsError('internal', 'Failed to fetch contract data');
  }
});

// Send payment success email (callable)
exports.sendPaymentSuccessEmail = functions.https.onCall(async (data, context) => {
  console.log('sendPaymentSuccessEmail called with data:', JSON.stringify(data, null, 2));
  
  if (!context.auth) {
    console.log('Authentication failed - no auth context');
    throw new functions.https.HttpsError('unauthenticated', 'Authentication required');
  }

  const {
    toEmail,
    fullName,
    amount,
    transactionId,
    paymentMethod,
    balanceBeforePayment,
    balanceAfterPayment,
    transactionDate,
  } = data || {};

  console.log('Extracted data:', {
    toEmail,
    fullName,
    amount,
    transactionId,
    paymentMethod,
    balanceBeforePayment,
    balanceAfterPayment,
    transactionDate
  });

  if (!toEmail || !amount || !transactionId) {
    console.log('Missing required fields:', { 
      toEmail: toEmail, 
      amount: amount, 
      transactionId: transactionId,
      toEmailType: typeof toEmail,
      amountType: typeof amount,
      transactionIdType: typeof transactionId
    });
    throw new functions.https.HttpsError(
      'invalid-argument',
      'Missing required fields: toEmail, amount, transactionId'
    );
  }

  try {
    // SMTP Configuration - Gmail
    const host = process.env.SMTP_HOST || functions.config().smtp?.host || 'smtp.gmail.com';
    const port = parseInt(process.env.SMTP_PORT || functions.config().smtp?.port || '587', 10);
    const user = process.env.SMTP_USER || functions.config().smtp?.user || 'baliwagcemeteryapp@gmail.com';
    const pass = process.env.SMTP_PASS || functions.config().smtp?.pass || 'gerf mpcy mvqo qpkd';
    const from = process.env.SMTP_FROM || functions.config().smtp?.from || 'Baliwag Cemetery App <baliwagcemeteryapp@gmail.com>';

    console.log('SMTP Configuration:', {
      host: host,
      port: port,
      user: user,
      from: from,
      hasPassword: !!pass
    });

    const transporter = nodemailer.createTransport({
      host,
      port,
      secure: port === 465,
      auth: { user, pass },
    });

    const subject = 'Payment Successful – Receipt and Details';
    const html = `
      <div style="font-family:Inter,system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif;line-height:1.6;color:#1b1b1b">
        <h2 style="color:#1B5E20;margin:0 0 12px">Payment Confirmed</h2>
        <p style="margin:0 0 16px">Hello ${fullName || 'Valued Customer'},</p>
        <p style="margin:0 0 16px">Thank you for your payment. Your transaction has been processed successfully.</p>
        <div style="background:#F8F9FA;border:1px solid #E8F5E8;border-radius:12px;padding:16px;margin:16px 0">
          <p style="margin:0 0 6px"><strong>Transaction ID:</strong> ${transactionId}</p>
          <p style="margin:0 0 6px"><strong>Amount:</strong> ₱${amount}</p>
          ${paymentMethod ? `<p style=\"margin:0 0 6px\"><strong>Payment Method:</strong> ${paymentMethod}</p>` : ''}
          ${transactionDate ? `<p style=\"margin:0 0 6px\"><strong>Date:</strong> ${transactionDate}</p>` : ''}
          ${balanceBeforePayment != null ? `<p style=\"margin:0 0 6px\"><strong>Balance Before:</strong> ₱${balanceBeforePayment}</p>` : ''}
          ${balanceAfterPayment != null ? `<p style=\"margin:0 0 6px\"><strong>Balance After:</strong> ₱${balanceAfterPayment}</p>` : ''}
        </div>
        <p style="margin:16px 0 0">If you have any questions, reply to this email.</p>
        <p style="margin:4px 0 0;color:#757575">— Baliwag Cemetery App</p>
      </div>
    `;

    console.log('Attempting to send email to:', toEmail);
    console.log('Email subject:', subject);
    
    const result = await transporter.sendMail({ from, to: toEmail, subject, html });
    
    console.log('Email sent successfully:', result.messageId);
    return { success: true, messageId: result.messageId };
  } catch (error) {
    console.error('sendPaymentSuccessEmail error:', error);
    console.error('Error details:', {
      message: error.message,
      code: error.code,
      response: error.response
    });
    throw new functions.https.HttpsError('internal', 'Failed to send email: ' + error.message);
  }
});

// AI Chat Support - Search Contracts
exports.searchContractsForAI = functions.https.onCall(async (data, context) => {
  const { searchTerm, searchType } = data;
  
  if (!searchTerm || typeof searchTerm !== 'string') {
    throw new functions.https.HttpsError('invalid-argument', 'Search term is required');
  }

  try {
    let query = admin.firestore().collection('contract');
    
    // Apply search based on type
    if (searchType === 'contractID' && !isNaN(parseInt(searchTerm))) {
      query = query.where('contractID', '==', parseInt(searchTerm));
    } else if (searchType === 'leessee') {
      // For name search, we'll get all and filter (since Firestore doesn't support case-insensitive search)
      const snapshot = await query.get();
      const results = [];
      
      snapshot.forEach((doc) => {
        const contractData = doc.data();
        if (contractData.leessee && 
            contractData.leessee.toLowerCase().includes(searchTerm.toLowerCase())) {
          results.push({
            id: doc.id,
            contractID: contractData.contractID,
            leessee: contractData.leessee,
            tombLocation: contractData.tombLocation,
            status: contractData.status,
            contractstatus: contractData.contractstatus,
            dateofexpiration: contractData.dateofexpiration,
            balance: contractData.balance,
            amount: contractData.amount,
            years: contractData.years
          });
        }
      });
      
      return {
        success: true,
        contracts: results,
        searchTerm: searchTerm,
        searchType: searchType,
        resultCount: results.length
      };
    }
    
    const snapshot = await query.get();
    const results = [];
    
    snapshot.forEach((doc) => {
      const contractData = doc.data();
      results.push({
        id: doc.id,
        contractID: contractData.contractID,
        leessee: contractData.leessee,
        tombLocation: contractData.tombLocation,
        status: contractData.status,
        contractstatus: contractData.contractstatus,
        dateofexpiration: contractData.dateofexpiration,
        balance: contractData.balance,
        amount: contractData.amount,
        years: contractData.years
      });
    });

    return {
      success: true,
      contracts: results,
      searchTerm: searchTerm,
      searchType: searchType,
      resultCount: results.length
    };
  } catch (error) {
    console.error('Error searching contracts for AI:', error);
    throw new functions.https.HttpsError('internal', 'Failed to search contracts');
  }
});

// AI Chat Support - Get Contract Statistics
exports.getContractStatsForAI = functions.https.onCall(async (data, context) => {
  try {
    const contractsSnapshot = await admin.firestore().collection('contract').get();
    
    let totalContracts = 0;
    let activeContracts = 0;
    let expiredContracts = 0;
    let totalBalance = 0;
    let contractsByYear = {};
    let contractsByStreet = {};
    
    contractsSnapshot.forEach((doc) => {
      const contractData = doc.data();
      totalContracts++;
      
      if (contractData.contractstatus === 'Active') {
        activeContracts++;
      } else if (contractData.contractstatus === 'Expired') {
        expiredContracts++;
      }
      
      if (contractData.balance && typeof contractData.balance === 'number') {
        totalBalance += contractData.balance;
      }
      
      if (contractData.years) {
        contractsByYear[contractData.years] = (contractsByYear[contractData.years] || 0) + 1;
      }
      
      if (contractData.street) {
        contractsByStreet[contractData.street] = (contractsByStreet[contractData.street] || 0) + 1;
      }
    });

    return {
      success: true,
      statistics: {
        totalContracts,
        activeContracts,
        expiredContracts,
        totalBalance,
        contractsByYear,
        contractsByStreet,
        averageBalance: totalContracts > 0 ? totalBalance / totalContracts : 0
      },
      timestamp: new Date().toISOString()
    };
  } catch (error) {
    console.error('Error fetching contract statistics for AI:', error);
    throw new functions.https.HttpsError('internal', 'Failed to fetch contract statistics');
  }
});

// AI Chat Support - Get User's Contracts and Deceased Records
exports.getUserContractsForAI = functions.https.onCall(async (data, context) => {
  // Verify user is authenticated
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'User must be authenticated');
  }

  const userId = context.auth.uid;

  try {
    // Get user information
    const userDoc = await admin.firestore().collection('users').doc(userId).get();
    if (!userDoc.exists) {
      throw new functions.https.HttpsError('not-found', 'User not found');
    }

    const userData = userDoc.data();

    // Get user's registered deceased records
    const deceasedSnapshot = await admin.firestore()
      .collection('registeredDeceasedUser')
      .where('userID', '==', userId)
      .get();

    const userDeceased = [];
    const contractIDs = [];

    deceasedSnapshot.forEach((doc) => {
      const deceasedData = doc.data();
      userDeceased.push({
        id: doc.id,
        registeredDeceased: deceasedData.registeredDeceased,
        contractID: deceasedData.contractID,
        registeredDate: deceasedData.registeredDate,
        birthDate: deceasedData.birthDate,
        deathDate: deceasedData.deathDate,
        relationship: deceasedData.relationship,
        location: deceasedData.location
      });
      
      if (deceasedData.contractID) {
        contractIDs.push(deceasedData.contractID);
      }
    });

    // Get contracts associated with this user
    const userContracts = [];
    if (contractIDs.length > 0) {
      for (const contractID of contractIDs) {
        const contractSnapshot = await admin.firestore()
          .collection('contract')
          .where('contractID', '==', contractID)
          .get();

        contractSnapshot.forEach((doc) => {
          const contractData = doc.data();
          userContracts.push({
            id: doc.id,
            contractID: contractData.contractID,
            leessee: contractData.leessee,
            tombLocation: contractData.tombLocation,
            amount: contractData.amount,
            balance: contractData.balance,
            status: contractData.status,
            contractstatus: contractData.contractstatus,
            dateIssued: contractData.dateIssued,
            dateEffective: contractData.dateEffective,
            dateofexpiration: contractData.dateofexpiration,
            years: contractData.years,
            street: contractData.street,
            measurement: contractData.measurement
          });
        });
      }
    }

    return {
      success: true,
      user: {
        uid: userId,
        email: userData.email,
        displayName: userData.displayName,
        fullname: userData.fullname
      },
      deceased: userDeceased,
      contracts: userContracts,
      summary: {
        totalDeceased: userDeceased.length,
        totalContracts: userContracts.length,
        activeContracts: userContracts.filter(c => c.contractstatus === 'Active').length,
        expiredContracts: userContracts.filter(c => c.contractstatus === 'Expired').length,
        totalBalance: userContracts.reduce((sum, c) => sum + (c.balance || 0), 0)
      },
      timestamp: new Date().toISOString()
    };
  } catch (error) {
    console.error('Error fetching user contracts for AI:', error);
    throw new functions.https.HttpsError('internal', 'Failed to fetch user contract data');
  }
});

// Test email function
exports.testEmail = functions.https.onCall(async (data, context) => {
  console.log('testEmail called with data:', JSON.stringify(data, null, 2));
  
  try {
    const result = await exports.sendPaymentSuccessEmail({
      toEmail: 'test@example.com',
      fullName: 'Test User',
      amount: 1000,
      transactionId: 'test-' + Date.now(),
      paymentMethod: 'Test Payment',
      balanceBeforePayment: 5000,
      balanceAfterPayment: 4000,
      transactionDate: new Date().toLocaleString()
    }, context);
    
    return { success: true, result };
  } catch (error) {
    console.error('Test email failed:', error);
    return { success: false, error: error.message };
  }
});

// AI Chat Support - Search User's Specific Data
exports.searchUserDataForAI = functions.https.onCall(async (data, context) => {
  // Verify user is authenticated
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'User must be authenticated');
  }

  const { searchTerm, searchType } = data;
  const userId = context.auth.uid;

  if (!searchTerm || typeof searchTerm !== 'string') {
    throw new functions.https.HttpsError('invalid-argument', 'Search term is required');
  }

  try {
    const results = {
      deceased: [],
      contracts: []
    };

    // Search user's deceased records
    const deceasedSnapshot = await admin.firestore()
      .collection('registeredDeceasedUser')
      .where('userID', '==', userId)
      .get();

    deceasedSnapshot.forEach((doc) => {
      const deceasedData = doc.data();
      const name = deceasedData.registeredDeceased || '';
      
      if (name.toLowerCase().includes(searchTerm.toLowerCase())) {
        results.deceased.push({
          id: doc.id,
          name: deceasedData.registeredDeceased,
          contractID: deceasedData.contractID,
          location: deceasedData.location,
          birthDate: deceasedData.birthDate,
          deathDate: deceasedData.deathDate,
          relationship: deceasedData.relationship
        });
      }
    });

    // Search user's contracts
    if (searchType === 'contractID' && !isNaN(parseInt(searchTerm))) {
      const contractSnapshot = await admin.firestore()
        .collection('contract')
        .where('contractID', '==', parseInt(searchTerm))
        .get();

      // Check if this contract belongs to the user
      for (const doc of contractSnapshot.docs) {
        const contractData = doc.data();
        const userDeceasedSnapshot = await admin.firestore()
          .collection('registeredDeceasedUser')
          .where('userID', '==', userId)
          .where('contractID', '==', contractData.contractID)
          .get();

        if (!userDeceasedSnapshot.empty) {
          results.contracts.push({
            id: doc.id,
            contractID: contractData.contractID,
            leessee: contractData.leessee,
            tombLocation: contractData.tombLocation,
            balance: contractData.balance,
            contractstatus: contractData.contractstatus,
            dateofexpiration: contractData.dateofexpiration,
            amount: contractData.amount,
            years: contractData.years
          });
        }
      }
    }

    return {
      success: true,
      searchTerm,
      searchType,
      results,
      resultCount: results.deceased.length + results.contracts.length,
      userId
    };
  } catch (error) {
    console.error('Error searching user data for AI:', error);
    throw new functions.https.HttpsError('internal', 'Failed to search user data');
  }
});