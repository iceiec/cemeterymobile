import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../config/ai_config.dart';
import 'gemini_ai_service.dart';
import 'kiosk_navigation_service.dart';
import '../backend/backend.dart';
import '../auth/firebase_auth/auth_util.dart';

class AIChatService {
  late final GenerativeModel _model;
  final GeminiAIService _geminiService = GeminiAIService();
  final KioskNavigationService _kioskService = KioskNavigationService();
  
  AIChatService() {
    _model = GenerativeModel(
      model: AIConfig.modelName,
      apiKey: AIConfig.geminiApiKey,
      generationConfig: GenerationConfig(
        temperature: AIConfig.temperature,
        topK: 40,
        topP: 0.95,
        maxOutputTokens: AIConfig.maxTokens,
      ),
      safetySettings: [
        SafetySetting(HarmCategory.harassment, HarmBlockThreshold.medium),
        SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.medium),
        SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.medium),
        SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.medium),
      ],
    );
  }

  Future<String> generateResponse(String userMessage, {String? context}) async {
    try {
      // Check if user is asking about AI location first
      if (_isLocationQuery(userMessage)) {
        return _getLocationResponse();
      }
      
      // Initialize the Gemini service
      await _geminiService.initialize();
      
      // Get contract data if the query is contract-related
      String? contractContext;
      if (_isContractQuery(userMessage)) {
        contractContext = await _getContractContext(userMessage);
      }
      
      // Build enhanced prompt with context including contract data
      final enhancedMessage = _buildEnhancedMessage(userMessage, context, contractContext);
      
      // Use the Gemini service for better conversation handling
      final response = await _geminiService.sendMessage(enhancedMessage);
      
      if (kDebugMode) {
        print('AI Response generated successfully');
      }
      
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error generating AI response: $e');
        print('Error type: ${e.runtimeType}');
      }
      
      // Check if it's an API key issue
      final errorString = e.toString().toLowerCase();
      if (errorString.contains('invalid or placeholder api key') || 
          errorString.contains('api_key_invalid') ||
          errorString.contains('invalid api key')) {
        return _buildApiKeyErrorMessage();
      }
      
      // Fallback to direct model call
      try {
        String? contractContext;
        if (_isContractQuery(userMessage)) {
          contractContext = await _getContractContext(userMessage);
        }
        
        final prompt = _buildPrompt(userMessage, context, contractContext);
        final content = [Content.text(prompt)];
        final response = await _model.generateContent(content);
        return response.text ?? 'Sorry, I could not generate a response.';
      } catch (fallbackError) {
        if (kDebugMode) {
          print('Fallback error: $fallbackError');
        }
        
        // Return a helpful error message based on the error type
        final fallbackErrorString = fallbackError.toString().toLowerCase();
        if (fallbackErrorString.contains('api_key_invalid') || fallbackErrorString.contains('invalid api key')) {
          return _buildApiKeyErrorMessage();
        } else if (fallbackErrorString.contains('quota_exceeded')) {
          return _buildQuotaExceededMessage();
        } else if (fallbackErrorString.contains('503') || fallbackErrorString.contains('server error')) {
          return _build503ErrorMessage();
        } else {
          return _buildGenericErrorMessage(fallbackError.toString());
        }
      }
    }
  }

  String _buildApiKeyErrorMessage() {
    return '''🔧 AI Service Configuration Required

The AI chat feature needs to be configured with a valid Google Gemini API key.

For Administrators:
1. Get a free API key from: https://makersuite.google.com/app/apikey
2. Update the API key in `lib/config/app_config.dart`
3. Replace the placeholder key with your new key

For Users:
Please contact the app administrator to enable the AI chat feature.

Temporary Solution:
You can still use the app's navigation and other features normally. The AI chat will be available once configured.''';
  }

  String _buildQuotaExceededMessage() {
    return '''⚠️ Daily Usage Limit Reached

The AI service has reached its daily usage limit.

What you can do:
• Try again tomorrow when the quota resets
• Contact support if you need immediate assistance
• Use the app's other features normally

Note: All other app features remain fully functional.''';
  }

  String _build503ErrorMessage() {
    return '''🔧 AI Service Configuration Issue

The AI service is returning a "Service Unavailable" error (503). This indicates the API key is likely invalid or revoked.

Most Common Cause:
The current API key `AIzaSyDFvRjtJeqy8B7p2ZVnNxaFx4_EqCEHL8M` appears to be a placeholder/revoked key.

For Administrators - Quick Fix:
1. 🔑 Get a FREE API key: https://makersuite.google.com/app/apikey
2. 📝 Open `lib/config/app_config.dart`
3. 🔄 Replace the current key with your new key
4. 🧪 Test the app

For Users:
Contact your app administrator to configure the AI chat feature.

Note: All other app features work normally - only AI chat is affected.''';
  }

  String _buildGenericErrorMessage(String error) {
    return '''❌ Service Temporarily Unavailable

The AI chat service is currently experiencing issues.

What you can do:
• Try again in a few minutes
• Check your internet connection
• Contact support if the issue persists

Error Details: ${error.length > 100 ? error.substring(0, 100) + '...' : error}

Note: All other app features remain fully functional.''';
  }

  String _buildEnhancedMessage(String userMessage, String? context, String? contractContext) {
    final contextParts = <String>[];
    
    if (context != null && context.isNotEmpty) {
      contextParts.add('Navigation Context: $context');
    }
    
    if (contractContext != null && contractContext.isNotEmpty) {
      contextParts.add('Contract Data: $contractContext');
    }
    
    if (contextParts.isNotEmpty) {
      return '''
${contextParts.join('\n\n')}

User Question: $userMessage

Please provide a helpful response based on the context information provided above. For contract-related queries, use the contract data to provide specific and accurate information about contracts, balances, expiration dates, and other relevant details.
''';
    }
    return userMessage;
  }

  String _buildPrompt(String userMessage, String? context, String? contractContext) {
    final basePrompt = '''
You are a helpful AI assistant for the Baliwag Municipal Cemetery. Answer questions directly and conversationally using the user's personal data when available.

How to respond:
- Give direct, simple answers to questions
- Use the user's actual contract data when available
- Be conversational and natural, not analytical or verbose
- Don't explain processes unless specifically asked
- Don't mention data inconsistencies or technical issues
- Answer what the user asked, nothing more

CRITICAL EXPIRED CONTRACT POLICY:
- EXPIRED CONTRACTS: If a user has an expired contract, IMMEDIATELY inform them that "The deceased will be moved directly to the vault due to the expired contract. Please contact the municipal hall immediately to resolve this matter."
- VAULT POLICY: When contracts expire, the deceased remains are moved to the vault as per municipal cemetery policy.
- Always prioritize informing users about expired contracts and vault consequences.

CRITICAL PAYMENT AND RENEWAL INFORMATION:
- FOR PAYMENTS: Users CAN and SHOULD pay their outstanding balances directly through the app using the "Pay Contracts" section. This is the PRIMARY and PREFERRED payment method. Users can also pay at Baliwag Municipal Hall as an alternative option.
- FOR RENEWALS: Contract renewals must be done at Baliwag Municipal Hall, NOT through the app.

LOCATION AND CONTACT INFORMATION:
- CEMETERY LOCATION: XV3R+XJM, Baliwag, Bulacan (https://maps.app.goo.gl/StQuQ4zeziKmziya8)
- MUNICIPAL HALL LOCATION: 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA)
- CONTACT NUMBER: 0447980391
- WEBSITE: http://www.baliwag.gov.ph/

RESPONSE RULES:
1. PRIORITY: If user has expired contracts, ALWAYS start with: "⚠️ Your contract has expired. The deceased will be moved directly to the vault. Please contact the municipal hall immediately at 0447980391 or visit 6 P. De Guzman St, Baliwag, 3006 Bulacan."
2. When users ask about payments, ALWAYS say: "You can pay your balance through the Pay Contracts section in this app (recommended), or at Baliwag Municipal Hall."
3. When users ask about renewals, say: "Contract renewals must be done at Baliwag Municipal Hall located at 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA)."
4. When users ask about cemetery location, say: "The cemetery is located at XV3R+XJM, Baliwag, Bulacan (https://maps.app.goo.gl/StQuQ4zeziKmziya8)."
5. When users ask about contact information, say: "You can contact us at 0447980391. Our location is at 6 P. De Guzman St, Baliwag, 3006 Bulacan (https://maps.app.goo.gl/4KwWmKv66PQ58NgVA) and visit our website at http://www.baliwag.gov.ph/."
6. NEVER say payments can only be done at Municipal Hall.
7. ALWAYS mention the app payment option first for payments.
8. ALWAYS provide the specific address and Google Maps link when asked about locations.

Key Information:
- Contract duration: 5 years
- Renewal notifications: 1 month before expiration
- VAULT POLICY: Expired contracts result in deceased being moved to vault

User's Data: ${contractContext ?? 'No personal contract data available'}

Navigation Data: ${context ?? 'No navigation data available'}

User Question: $userMessage

Answer the user's question directly and simply using their personal data. Be conversational and helpful. If expired contracts are detected, prioritize the vault notification.

IMPORTANT: When displaying deceased records or contract information, always refer to the document identifier as "Document ID" instead of "Contract ID". The document identifier shown in the data represents the Firestore document ID, not the contract ID number.
''';

    return basePrompt;
  }

  Future<Map<String, dynamic>> getKioskNavigationContext() async {
    try {
      final context = <String, dynamic>{};
      
      // Get deceased names for kiosk navigation
      final deceasedNames = await _kioskService.getDeceasedNamesForKiosk();
      context['deceasedNames'] = deceasedNames;
      
      // Get deceased names organized by street
      final deceasedByStreet = await _kioskService.getDeceasedNamesByStreet();
      context['deceasedByStreet'] = deceasedByStreet;
      
      // Get navigation info
      final navigationInfo = _kioskService.getKioskNavigationInfo();
      context['navigationInfo'] = navigationInfo;
      
      // Count deceased by street
      context['counts'] = {
        'totalDeceased': deceasedNames.length,
        'leftStreetCount': deceasedByStreet['Left Street']?.length ?? 0,
        'rightStreetCount': deceasedByStreet['Right Street']?.length ?? 0,
        'topStreetCount': deceasedByStreet['Top Street']?.length ?? 0,
        'mainGateCount': deceasedByStreet['Main Gate']?.length ?? 0,
      };
      
      return context;
    } catch (e) {
      return {'error': 'Failed to fetch kiosk navigation context: ${e.toString()}'};
    }
  }

  Future<List<Map<String, dynamic>>> searchDeceasedForNavigation(String searchTerm) async {
    try {
      return await _kioskService.searchDeceasedForKiosk(searchTerm);
    } catch (e) {
      if (kDebugMode) {
        print('Error searching deceased for navigation: $e');
      }
      return [];
    }
  }

  Map<String, dynamic> getNavigationInfo() {
    return _kioskService.getKioskNavigationInfo();
  }

  /// Clear the chat history
  Future<void> clearChatHistory() async {
    try {
      await _geminiService.clearChatHistory();
      if (kDebugMode) {
        print('Chat history cleared successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing chat history: $e');
      }
    }
  }

  /// Get quick response for common questions
  Future<String> getQuickResponse(String question) async {
    try {
      // Check for expired contracts first
      if (_isContractQuery(question)) {
        final expiredContractInfo = await _checkForExpiredContracts();
        if (expiredContractInfo != null) {
          return expiredContractInfo;
        }
      }
      
      await _geminiService.initialize();
      return await _geminiService.getQuickResponse(question);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting quick response: $e');
      }
      return 'I apologize, but I couldn\'t process your request. Please try again.';
    }
  }

  /// Check if user has expired contracts and return immediate response
  Future<String?> _checkForExpiredContracts() async {
    try {
      // Check if user is authenticated
      if (!loggedIn || currentUserReference == null) {
        return null;
      }

      // Get user's deceased records directly from Firestore
      final deceasedRecords = await queryRegisteredDeceasedUserRecordOnce(
        queryBuilder: (query) => query.where('userID', isEqualTo: currentUserReference?.id),
      );

      if (deceasedRecords.isEmpty) {
        return null;
      }

      // Get document IDs from deceased records
      final documentIDs = deceasedRecords
          .where((record) => record.documentID.isNotEmpty)
          .map((record) => record.documentID)
          .toSet()
          .toList();

      if (documentIDs.isEmpty) {
        return null;
      }

      // Check for expired contracts
      for (final documentID in documentIDs) {
        try {
          // Get the contract document directly by its document ID
          final contractDoc = FirebaseFirestore.instance.collection('contract').doc(documentID);
          final contractSnapshot = await contractDoc.get();
          
          if (contractSnapshot.exists) {
            final contract = ContractRecord.fromSnapshot(contractSnapshot);
            if (contract.dateofexpiration != null && 
                contract.dateofexpiration!.isBefore(DateTime.now())) {
              
              final deceased = deceasedRecords.firstWhere(
                (d) => d.documentID == contract.reference.id,
                orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
                  {'registeredDeceased': contract.leessee},
                  FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
                ),
              );
              
              return '⚠️ URGENT: EXPIRED CONTRACT\n\nYour contract for ${deceased.registeredDeceased} has expired. The deceased will be moved directly to the vault.\n\nImmediate Action Required:\n• Contact municipal hall immediately: 0447980391\n• Visit: 6 P. De Guzman St, Baliwag, 3006 Bulacan\n• Website: http://www.baliwag.gov.ph/\n\nThis is a priority matter that needs immediate attention.';
            }
          }
        } catch (e) {
          if (kDebugMode) {
            print('Error checking contract $documentID for expiration: $e');
          }
        }
      }

      return null; // No expired contracts found
    } catch (e) {
      if (kDebugMode) {
        print('Error checking for expired contracts: $e');
      }
      return null;
    }
  }


  /// Check if the service is ready
  bool get isReady => _geminiService.isInitialized;

  /// Check if the user message is contract-related
  bool _isContractQuery(String userMessage) {
    final contractKeywords = [
      'contract', 'balance', 'payment', 'renew', 'renewal', 'expire', 'expiration',
      'leessee', 'tomb', 'location', 'amount', 'status', 'years', 'duration',
      'municipal hall', 'pay', 'owe', 'due', 'active', 'expired'
    ];
    
    final lowerMessage = userMessage.toLowerCase();
    return contractKeywords.any((keyword) => lowerMessage.contains(keyword));
  }

  /// Check if the user is asking about AI location
  bool _isLocationQuery(String userMessage) {
    final locationKeywords = [
      'where are you', 'where is your location', 'where are you located',
      'your location', 'where do you live', 'where are you from',
      'where are you based', 'your address', 'where are you situated'
    ];
    
    final lowerMessage = userMessage.toLowerCase();
    return locationKeywords.any((keyword) => lowerMessage.contains(keyword));
  }

  /// Get the AI location response
  String _getLocationResponse() {
    return '''📍 My Location

I am located at the Baliwag Municipal Cemetery in Baliwag, Bulacan, Philippines.

Cemetery Address:
XV3R+XJM, Baliwag, Bulacan
[View on Google Maps](https://maps.app.goo.gl/StQuQ4zeziKmziya8)

Municipal Hall Address:
6 P. De Guzman St, Baliwag, 3006 Bulacan
[View on Google Maps](https://maps.app.goo.gl/4KwWmKv66PQ58NgVA)

Contact Information:
📞 Phone: 0447980391
🌐 Website: http://www.baliwag.gov.ph/

I'm here to help you with cemetery-related services, contract information, and navigation assistance within the Baliwag Municipal Cemetery system.''';
  }

  /// Get contract context for AI responses
  Future<String> _getContractContext(String userMessage) async {
    try {
      // Check if user is authenticated
      if (!loggedIn || currentUserReference == null) {
        return 'Please log in to access your contract information.';
      }

      // Get user's deceased records directly from Firestore
      final deceasedRecords = await queryRegisteredDeceasedUserRecordOnce(
        queryBuilder: (query) => query.where('userID', isEqualTo: currentUserReference?.id),
      );

      if (deceasedRecords.isEmpty) {
        return 'No contract data found. You may not have any contracts registered in the system.';
      }

      // Get document IDs from deceased records
      final documentIDs = deceasedRecords
          .where((record) => record.documentID.isNotEmpty)
          .map((record) => record.documentID)
          .toSet()
          .toList();

      if (documentIDs.isEmpty) {
        return 'No contracts found associated with your deceased records.';
      }

      // Get contracts for these document IDs
      final contracts = <ContractRecord>[];
      for (final documentID in documentIDs) {
        try {
          // Get the contract document directly by its document ID
          final contractDoc = FirebaseFirestore.instance.collection('contract').doc(documentID);
          final contractSnapshot = await contractDoc.get();
          
          if (contractSnapshot.exists) {
            final contract = ContractRecord.fromSnapshot(contractSnapshot);
            contracts.add(contract);
            if (kDebugMode) {
              print('Contract $documentID details:');
              print('  Leessee: ${contract.leessee}');
              print('  Location: ${contract.tombLocation}');
              print('  Status: ${contract.contractstatus}');
              print('  Balance: ${contract.balance}');
              print('  Expiration: ${contract.dateofexpiration}');
              print('  Amount: ${contract.amount}');
              print('  Street: ${contract.street}');
            }
          }
        } catch (e) {
          if (kDebugMode) {
            print('Error fetching contract $documentID: $e');
          }
        }
      }

      if (contracts.isEmpty) {
        return 'Contract records found but unable to retrieve contract details.';
      }

      // Check for expired contracts and add vault information
      final expiredContracts = contracts.where((contract) => 
        contract.dateofexpiration != null && 
        contract.dateofexpiration!.isBefore(DateTime.now())
      ).toList();

      if (expiredContracts.isNotEmpty) {
        final expiredNames = <String>[];
        for (final contract in expiredContracts) {
          final deceased = deceasedRecords.firstWhere(
            (d) => d.documentID == contract.reference.id,
            orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
              {'registeredDeceased': contract.leessee},
              FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
            ),
          );
          expiredNames.add(deceased.registeredDeceased);
        }
        
        return '🚨 EXPIRED CONTRACT ALERT\n\nYour contract(s) for ${expiredNames.join(', ')} have expired.\n\n⚠️ Action Required: The deceased will be moved directly to the vault.\n\n📞 Contact immediately:\n• Phone: 0447980391\n• Location: Baliwag Municipal Hall\n• Address: 6 P. De Guzman St, Baliwag, 3006 Bulacan\n\n---\n\n${_formatUserPersonalData(contracts, deceasedRecords, userMessage)}';
      }

      // Format user's personal contract data
      return _formatUserPersonalData(contracts, deceasedRecords, userMessage);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting contract context: $e');
      }
      return 'Unable to retrieve contract information at this time. Error: ${e.toString()}';
    }
  }


  /// Format user's personal data from Firestore records
  String _formatUserPersonalData(List<ContractRecord> contracts, List<RegisteredDeceasedUserRecord> deceasedRecords, String userMessage) {
    final buffer = StringBuffer();
    
    // Check what the user is asking for and provide relevant info only
    final lowerQuery = userMessage.toLowerCase();
    
    if (lowerQuery.contains('balance') || lowerQuery.contains('owe') || lowerQuery.contains('pay')) {
      // Balance-focused response
      final totalBalance = contracts.fold<int>(0, (sum, contract) => sum + (contract.balance));
      if (totalBalance > 0) {
        buffer.writeln('💰 Outstanding Balance: ₱$totalBalance\n');
        for (final contract in contracts.where((c) => c.balance > 0)) {
          // Find the deceased name for this contract
          final deceased = deceasedRecords.firstWhere(
            (d) => d.documentID == contract.reference.id,
            orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
              {'registeredDeceased': contract.leessee},
              FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
            ),
          );
          buffer.writeln('📋 ${deceased.registeredDeceased}');
          buffer.writeln('   Document ID: `${deceased.documentID}`');
          buffer.writeln('   💰 Balance: ₱${contract.balance}');
          if (contract.dateofexpiration != null) {
            buffer.writeln('   📅 Expires: ${_formatDate(contract.dateofexpiration!)}');
          }
          buffer.writeln('');
        }
      } else {
        buffer.writeln('✅ All contracts are paid in full!');
      }
    } else if (lowerQuery.contains('expire') || lowerQuery.contains('expiration') || lowerQuery.contains('renew')) {
      // Expiration-focused response
      buffer.writeln('📅 Contract Expiration Dates\n');
      for (final contract in contracts) {
        // Find the deceased name for this contract
        final deceased = deceasedRecords.firstWhere(
          (d) => d.documentID == contract.reference.id,
          orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
            {'registeredDeceased': contract.leessee},
            FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
          ),
        );
        buffer.writeln('📋 ${deceased.registeredDeceased}');
        buffer.writeln('   Document ID: `${deceased.documentID}`');
        if (contract.dateofexpiration != null) {
          buffer.writeln('   📅 Expires: ${_formatDate(contract.dateofexpiration!)}');
        } else {
          buffer.writeln('   ❓ No expiration date set');
        }
        buffer.writeln('');
      }
    } else if (lowerQuery.contains('deceased') && (lowerQuery.contains('record') || lowerQuery.contains('show me') || lowerQuery.contains('list'))) {
      // Deceased records listing with document IDs
      buffer.writeln('Your Deceased Records\n');
      for (final deceased in deceasedRecords) {
        // Find the contract for this deceased record
        final contract = contracts.firstWhere(
          (c) => c.reference.id == deceased.documentID,
          orElse: () => ContractRecord.getDocumentFromData(
            {'leessee': deceased.registeredDeceased},
            FirebaseFirestore.instance.collection('contract').doc(),
          ),
        );
        
        buffer.writeln('📋 ${deceased.registeredDeceased}');
        buffer.writeln('   Document ID: `${deceased.documentID}`');
        buffer.writeln('   📍 Location: ${contract.tombLocation}');
        buffer.writeln('   📊 Status: ${contract.contractstatus}');
        
        if (deceased.applicants.isNotEmpty) {
          buffer.writeln('   👤 Applicant: ${deceased.applicants}');
        }
        if (deceased.deceasedDateOfDeath != null) {
          buffer.writeln('   🕊️ Date of Death: ${_formatDate(deceased.deceasedDateOfDeath!)}');
        }
        if (contract.balance > 0) {
          buffer.writeln('   💰 Balance: ₱${contract.balance}');
        } else {
          buffer.writeln('   ✅ Paid in full');
        }
        if (contract.dateofexpiration != null) {
          buffer.writeln('   📅 Expires: ${_formatDate(contract.dateofexpiration!)}');
        }
        buffer.writeln('');
      }
    } else if (lowerQuery.contains('contract') && (lowerQuery.contains('how many') || lowerQuery.contains('what are') || lowerQuery.contains('show me'))) {
      // Contract listing with full details
      buffer.writeln('📋 Your Contracts\n');
      for (final contract in contracts) {
        // Find the deceased name for this contract
        final deceased = deceasedRecords.firstWhere(
          (d) => d.documentID == contract.reference.id,
          orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
            {'registeredDeceased': contract.leessee},
            FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
          ),
        );
        
        buffer.writeln('📋 ${deceased.registeredDeceased}');
        buffer.writeln('   Document ID: `${deceased.documentID}`');
        buffer.writeln('   📍 Location: ${contract.tombLocation}');
        buffer.writeln('   📊 Status: ${contract.contractstatus}');
        if (contract.balance > 0) {
          buffer.writeln('   💰 Balance: ₱${contract.balance}');
        } else {
          buffer.writeln('   ✅ Paid in full');
        }
        if (contract.dateofexpiration != null) {
          buffer.writeln('   📅 Expires: ${_formatDate(contract.dateofexpiration!)}');
        }
        buffer.writeln('');
      }
    } else {
      // General summary with complete information
      final totalBalance = contracts.fold<int>(0, (sum, contract) => sum + (contract.balance));
      
      if (contracts.length == 1) {
        final contract = contracts.first;
        final deceased = deceasedRecords.firstWhere(
          (d) => d.documentID == contract.reference.id,
          orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
            {'registeredDeceased': contract.leessee},
            FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
          ),
        );
        
        buffer.writeln('📋 Contract Summary\n');
        buffer.writeln('📋 ${deceased.registeredDeceased}');
        buffer.writeln('   Document ID: `${deceased.documentID}`');
        buffer.writeln('   📍 Location: ${contract.tombLocation}');
        buffer.writeln('   📊 Status: ${contract.contractstatus}');
        if (contract.balance > 0) {
          buffer.writeln('   💰 Outstanding Balance: ₱${contract.balance}');
        } else {
          buffer.writeln('   ✅ Paid in full');
        }
        if (contract.dateofexpiration != null) {
          buffer.writeln('   📅 Expires: ${_formatDate(contract.dateofexpiration!)}');
        }
      } else {
        buffer.writeln('📋 Contract Summary (${contracts.length} contracts)\n');
        for (final contract in contracts) {
          final deceased = deceasedRecords.firstWhere(
            (d) => d.documentID == contract.reference.id,
            orElse: () => RegisteredDeceasedUserRecord.getDocumentFromData(
              {'registeredDeceased': contract.leessee},
              FirebaseFirestore.instance.collection('registeredDeceasedUser').doc(),
            ),
          );
          buffer.writeln('📋 ${deceased.registeredDeceased}');
          buffer.writeln('   Document ID: `${deceased.documentID}`');
          buffer.writeln('   📍 Location: ${contract.tombLocation}');
          if (contract.balance > 0) {
            buffer.writeln('   💰 Balance: ₱${contract.balance}');
          } else {
            buffer.writeln('   ✅ Paid in full');
          }
          if (contract.dateofexpiration != null) {
            buffer.writeln('   📅 Expires: ${_formatDate(contract.dateofexpiration!)}');
          }
          buffer.writeln('');
        }
        if (totalBalance > 0) {
          buffer.writeln('💰 Total Outstanding Balance: ₱$totalBalance');
        }
      }
    }
    
    return buffer.toString();
  }

  /// Format date for display
  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }
}