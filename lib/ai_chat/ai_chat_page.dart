import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/ai_chat_service.dart';
import 'ai_chat_model.dart';

export 'ai_chat_model.dart';

class AiChatPage extends StatefulWidget {
  const AiChatPage({Key? key}) : super(key: key);

  static String routeName = 'ai-chat-page';
  static String routePath = '/ai-chat-page';

  @override
  _AiChatPageState createState() => _AiChatPageState();
}

class _AiChatPageState extends State<AiChatPage> with TickerProviderStateMixin {
  late AiChatModel _model;
  late AIChatService _aiService;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  List<ChatMessage> _messages = [];
  bool _isLoading = false;
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _model = AiChatModel();
    _aiService = AIChatService();
    _tabController = TabController(length: 2, vsync: this);
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _model.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _addWelcomeMessage() {
    _messages.add(ChatMessage(
      text: "welcome_message_with_suggestions",
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }


  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final userMessage = _messageController.text.trim();
    _messageController.clear();

    // Add user message
    setState(() {
      _messages.add(ChatMessage(
        text: userMessage,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isLoading = true;
    });

    _scrollToBottom();

    try {
      // Get kiosk navigation context
      final kioskContext = await _aiService.getKioskNavigationContext();
      final navigationInfo = _aiService.getNavigationInfo();
      
      // Generate AI response
      final response = await _aiService.generateResponse(
        userMessage,
        context: 'Kiosk Navigation: $kioskContext, Navigation Info: $navigationInfo',
      );

      setState(() {
        _messages.add(ChatMessage(
          text: response,
          isUser: false,
          timestamp: DateTime.now(),
        ));
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _messages.add(ChatMessage(
          text: "Sorry, I encountered an error: ${e.toString()}",
          isUser: false,
          timestamp: DateTime.now(),
        ));
        _isLoading = false;
      });
    }

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendQuickChatMessage(String question) async {
    // Add user message
    setState(() {
      _messages.add(ChatMessage(
        text: question,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _isLoading = true;
    });

    _scrollToBottom();
    
    // Switch to chat tab immediately to show the user message
    _tabController.animateTo(0);

    // Get predefined response for the question
    final response = _getQuickChatResponse(question);

    // Simulate a brief loading delay for better UX
    await Future.delayed(Duration(milliseconds: 500));

    setState(() {
      _messages.add(ChatMessage(
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      ));
      _isLoading = false;
    });
    
    _scrollToBottom();
  }

  String _getQuickChatResponse(String question) {
    final lowerQuestion = question.toLowerCase();
    
    // Find Your Deceased Records
    if (lowerQuestion.contains('show me my deceased records') || lowerQuestion.contains('my deceased records')) {
      return '''🔍 **Your Deceased Records**

I can help you find your deceased records. To view your registered deceased persons:

1. Go to **"View Profile"** section in the main dashboard
2. Look for **"Registered Deceased"** section
3. You'll see all your registered deceased persons with their details

**Information Available:**
• Deceased person's name
• Registration date
• Contract details
• Tomb location
• Contract status

If you need help navigating to your tomb location, just ask me!''';
    }
    
    if (lowerQuestion.contains('where is') && lowerQuestion.contains('name')) {
      return '''📍 **Finding Deceased Location**

To find the specific location of a deceased person:

1. Go to **"View Profile"** section
2. Look for the deceased person's name in your records
3. Check the **"Tomb Location"** field
4. Use the **"Navigate to Tomb"** feature for directions

**Location Information Includes:**
• Specific plot number
• Street/area within cemetery
• GPS coordinates (if available)

Would you like me to help you get directions to the cemetery or navigate to a specific tomb?''';
    }
    
    if (lowerQuestion.contains('find my registered deceased') || lowerQuestion.contains('search for deceased')) {
      return '''🔎 **Searching Deceased Records**

To find your registered deceased persons:

**Quick Steps:**
1. Open **"View Profile"** from main dashboard
2. Scroll to **"Deceased Records"** section
3. View all your registered deceased persons

**Search Features:**
• Filter by name
• Sort by registration date
• View contract status
• Check payment status

**Need Help?**
• Contact: 0447980391
• Visit: Baliwag Municipal Hall
• Website: http://www.baliwag.gov.ph/

Is there a specific deceased person you're looking for?''';
    }

    // Your Contract Information
    if (lowerQuestion.contains('what are my contracts') || lowerQuestion.contains('my contracts')) {
      return '''💳 **Your Contract Information**

To view your contract details:

**Access Your Contracts:**
1. Go to **"View Profile"** section
2. Look for **"Contract Details"** section
3. View all your active contracts

**Contract Information Shows:**
• Contract ID and number
• Deceased person's name
• Contract start and expiration dates
• Outstanding balance (if any)
• Payment status
• Tomb location

**Important:** Contract duration is 5 years. Check expiration dates regularly!

Need help with payments or renewals?''';
    }
    
    if (lowerQuestion.contains('contract balance') || lowerQuestion.contains('my balance')) {
      return '''💰 **Your Contract Balance**

To check your outstanding balance:

**View Balance:**
1. Go to **"View Profile"** section
2. Check **"Contract Balance"** field
3. See detailed breakdown by contract

**Payment Options:**
• **App Payment (Recommended):** Use "Pay Contracts" section
• **Municipal Hall:** Visit Baliwag Municipal Hall
• **Contact:** 0447980391 for assistance

**Important:** 
⚠️ If your contract has expired, the deceased will be moved directly to the vault. Contact the municipal hall immediately!

Need help making a payment?''';
    }
    
    if (lowerQuestion.contains('contract expire') || lowerQuestion.contains('when does my contract')) {
      return '''📅 **Contract Expiration Information**

To check your contract expiration dates:

**View Expiration Dates:**
1. Go to **"View Profile"** section
2. Check **"Contract Details"** section
3. Look for expiration dates for each contract

**Contract Details:**
• Duration: 5 years from start date
• Renewal notifications: 1 month before expiration
• Renewal location: Baliwag Municipal Hall only

**⚠️ URGENT - Expired Contracts:**
If your contract has expired, the deceased will be moved directly to the vault. Contact immediately:
• Phone: 0447980391
• Location: 6 P. De Guzman St, Baliwag, 3006 Bulacan

Need to renew your contract?''';
    }
    
    if (lowerQuestion.contains('show me my contract details')) {
      return '''📋 **Complete Contract Details**

To view your full contract information:

**Access Complete Details:**
1. Go to **"View Profile"** section
2. Tap on **"Contract Details"**
3. View comprehensive contract information

**Full Details Include:**
• Contract ID and reference number
• Deceased person's full name
• Contract start and end dates
• Total contract amount
• Outstanding balance
• Payment history
• Tomb location and plot details
• Contract status (Active/Expired)
• Street/area within cemetery

**Quick Actions Available:**
• Make payments
• View transaction history
• Get navigation to tomb location

Need specific information about any contract?''';
    }

    // Navigation Help
    if (lowerQuestion.contains('tomb location') || lowerQuestion.contains('navigate to tomb')) {
      return '''🗺️ **Navigation to Tomb Location**

To get directions to your tomb location:

**Step-by-Step Navigation:**
1. Go to **"View Profile"** section
2. Find your deceased person's tomb location
3. Use **"Navigate to Tomb"** feature
4. Get GPS directions to the cemetery

**Cemetery Location:**
📍 **Baliwag Municipal Cemetery**
• Address: XV3R+XJM, Baliwag, Bulacan
• Google Maps: https://maps.app.goo.gl/StQuQ4zeziKmziya8

**Navigation Features:**
• GPS coordinates
• Street-level directions
• Tomb plot identification
• Parking information

**Need More Help?**
• Contact: 0447980391
• Municipal Hall: 6 P. De Guzman St, Baliwag, 3006 Bulacan

Ready to navigate to your tomb location?''';
    }
    
    if (lowerQuestion.contains('show me directions') || lowerQuestion.contains('directions')) {
      return '''🧭 **Getting Directions**

Here's how to get directions to the cemetery:

**Cemetery Location:**
📍 **Baliwag Municipal Cemetery**
• Full Address: XV3R+XJM, Baliwag, Bulacan
• Google Maps Link: https://maps.app.goo.gl/StQuQ4zeziKmziya8

**Direction Options:**
1. **GPS Navigation:** Use the app's navigation feature
2. **Google Maps:** Tap the link above
3. **Manual Directions:** Ask for step-by-step guidance

**Municipal Hall (for payments/renewals):**
📍 **Baliwag Municipal Hall**
• Address: 6 P. De Guzman St, Baliwag, 3006 Bulacan
• Google Maps: https://maps.app.goo.gl/4KwWmKv66PQ58NgVA

**Contact for Help:**
• Phone: 0447980391
• Website: http://www.baliwag.gov.ph/

Need specific directions from your current location?''';
    }
    
    if (lowerQuestion.contains('where is the cemetery')) {
      return '''🏛️ **Cemetery Location Details**

**Baliwag Municipal Cemetery Location:**

📍 **Full Address:**
XV3R+XJM, Baliwag, Bulacan, Philippines

**Access Information:**
• **GPS Coordinates:** Available in app navigation
• **Google Maps:** https://maps.app.goo.gl/StQuQ4zeziKmziya8
• **Public Transportation:** Accessible by jeepney and tricycle
• **Parking:** Available on-site

**Nearby Landmarks:**
• Baliwag Municipal Hall (6 P. De Guzman St)
• Baliwag Public Market
• Baliwag Central School

**Contact Information:**
• Phone: 0447980391
• Website: http://www.baliwag.gov.ph/
• Operating Hours: Contact for current schedule

Need directions or more specific location information?''';
    }

    // Payment & Renewal
    if (lowerQuestion.contains('where do i pay') || lowerQuestion.contains('pay my balance')) {
      return '''💳 **Payment Options**

You have multiple convenient payment options:

**📱 App Payment (Recommended):**
1. Go to **"Pay Contracts"** section in this app
2. Select your contract(s) to pay
3. Choose payment method
4. Complete payment securely

**🏛️ Municipal Hall Payment:**
• Location: 6 P. De Guzman St, Baliwag, 3006 Bulacan
• Google Maps: https://maps.app.goo.gl/4KwWmKv66PQ58NgVA
• Contact: 0447980391

**Payment Information:**
• Accepted methods: Cash, check, online transfer
• Receipt provided for all payments
• Payment history available in app

**⚠️ Important:** App payment is the fastest and most convenient method!

Need help with the payment process?''';
    }
    
    if (lowerQuestion.contains('when do i need to renew') || lowerQuestion.contains('need to renew')) {
      return '''🔄 **Contract Renewal Information**

**Renewal Schedule:**
• **Contract Duration:** 5 years
• **Renewal Notice:** 1 month before expiration
• **Renewal Location:** Baliwag Municipal Hall only (not available in app)

**Renewal Process:**
1. **Notification:** You'll receive a notice 1 month before expiration
2. **Visit Municipal Hall:** 6 P. De Guzman St, Baliwag, 3006 Bulacan
3. **Bring Required Documents:** ID, previous contract, payment
4. **Complete Renewal:** New 5-year contract issued

**⚠️ URGENT - Expired Contracts:**
If your contract has expired, the deceased will be moved directly to the vault. Contact immediately:
• Phone: 0447980391
• Emergency: Visit municipal hall immediately

**Important:** Renewals must be done in person at the municipal hall.

Need to check your contract expiration date?''';
    }
    
    if (lowerQuestion.contains('how much do i owe') || lowerQuestion.contains('much do i owe')) {
      return '''💰 **Your Outstanding Balance**

To check how much you owe:

**View Your Balance:**
1. Go to **"View Profile"** section
2. Check **"Outstanding Balance"** field
3. See breakdown by contract

**Balance Information Shows:**
• Total amount owed across all contracts
• Individual contract balances
• Payment due dates
• Payment history

**Payment Options:**
• **App Payment:** Use "Pay Contracts" section (recommended)
• **Municipal Hall:** 6 P. De Guzman St, Baliwag, 3006 Bulacan
• **Contact:** 0447980391 for assistance

**⚠️ Important:** If you have an expired contract, the deceased will be moved to the vault. Contact the municipal hall immediately!

Ready to make a payment?''';
    }
    
    if (lowerQuestion.contains('how to pay my contract')) {
      return '''💳 **How to Pay Your Contract**

**Step-by-Step Payment Guide:**

**📱 Option 1: App Payment (Recommended)**
1. Open the app and go to **"Pay Contracts"** section
2. Select the contract(s) you want to pay
3. Choose your payment method
4. Enter payment amount
5. Complete the payment securely
6. Receive instant confirmation

**🏛️ Option 2: Municipal Hall Payment**
1. Visit: 6 P. De Guzman St, Baliwag, 3006 Bulacan
2. Bring valid ID and contract information
3. Pay at the cashier's office
4. Get official receipt

**Accepted Payment Methods:**
• Cash
• Check
• Online bank transfer
• Credit/debit cards (at municipal hall)

**Contact for Help:**
• Phone: 0447980391
• Website: http://www.baliwag.gov.ph/

**⚠️ Note:** App payment is faster and more convenient!

Need help with any payment step?''';
    }

    // Contact & Support
    if (lowerQuestion.contains('contact number') || lowerQuestion.contains('your contact')) {
      return '''📞 **Contact Information**

**Primary Contact:**
• **Phone:** 0447980391
• **Available:** Business hours (contact for current schedule)

**Location & Address:**
🏛️ **Baliwag Municipal Hall**
• Address: 6 P. De Guzman St, Baliwag, 3006 Bulacan
• Google Maps: https://maps.app.goo.gl/4KwWmKv66PQ58NgVA

**Cemetery Location:**
🏛️ **Baliwag Municipal Cemetery**
• Address: XV3R+XJM, Baliwag, Bulacan
• Google Maps: https://maps.app.goo.gl/StQuQ4zeziKmziya8

**Online Resources:**
• **Website:** http://www.baliwag.gov.ph/
• **Email:** Available on official website

**Emergency Contact:**
For urgent cemetery matters, call 0447980391 immediately.

Need specific department contact information?''';
    }
    
    if (lowerQuestion.contains('where is the municipal hall') || lowerQuestion.contains('municipal hall')) {
      return '''🏛️ **Baliwag Municipal Hall Location**

**Complete Address:**
6 P. De Guzman St, Baliwag, 3006 Bulacan, Philippines

**Access Information:**
• **Google Maps:** https://maps.app.goo.gl/4KwWmKv66PQ58NgVA
• **GPS Coordinates:** Available in the link above
• **Public Transportation:** Accessible by jeepney and tricycle

**Services Available:**
• Contract renewals
• Payment processing
• Document requests
• General inquiries

**Nearby Landmarks:**
• Baliwag Municipal Cemetery
• Baliwag Public Market
• Baliwag Central School

**Contact:**
• Phone: 0447980391
• Website: http://www.baliwag.gov.ph/

**Important:** Contract renewals must be done here, not through the app.

Need directions or more information?''';
    }
    
    if (lowerQuestion.contains('operating hours') || lowerQuestion.contains('your hours')) {
      return '''🕒 **Operating Hours**

**Municipal Hall Hours:**
• **Business Days:** Monday to Friday
• **Hours:** Contact 0447980391 for current schedule
• **Weekends:** Contact for availability

**Cemetery Access:**
• **Daily Access:** Generally available
• **Visiting Hours:** Contact for specific times
• **Emergency Access:** Available for urgent matters

**Contact for Current Hours:**
• **Phone:** 0447980391
• **Website:** http://www.baliwag.gov.ph/

**Emergency Services:**
For urgent cemetery matters outside business hours, call 0447980391 for emergency contact information.

**Important:** Contract renewals and payments are typically processed during municipal hall business hours.

Need to schedule a visit or appointment?''';
    }
    
    if (lowerQuestion.contains('emergency contact') || lowerQuestion.contains('emergency')) {
      return '''🚨 **Emergency Contact Information**

**For Urgent Cemetery Matters:**

**Primary Emergency Contact:**
• **Phone:** 0447980391
• **Available:** 24/7 for emergencies
• **Location:** Baliwag Municipal Hall

**Emergency Situations Include:**
• Expired contracts (deceased moved to vault)
• Urgent tomb issues
• Emergency burials
• Security concerns
• Natural disasters affecting cemetery

**Non-Emergency Contact:**
• **Regular Hours:** Contact 0447980391 for business hours
• **Website:** http://www.baliwag.gov.ph/
• **Email:** Available on official website

**⚠️ URGENT - Expired Contracts:**
If your contract has expired, this is an emergency situation. The deceased will be moved directly to the vault. Contact 0447980391 immediately!

**Cemetery Location (for emergencies):**
XV3R+XJM, Baliwag, Bulacan

Need immediate assistance?''';
    }

    // Urgent Matters
    if (lowerQuestion.contains('contract has expired') || lowerQuestion.contains('my contract has expired')) {
      return '''⚠️ **URGENT: EXPIRED CONTRACT**

This is a critical situation that requires immediate action!

**IMMEDIATE STEPS REQUIRED:**
1. **Contact Municipal Hall NOW:** 0447980391
2. **Visit Immediately:** 6 P. De Guzman St, Baliwag, 3006 Bulacan
3. **Bring:** Valid ID, previous contract documents, payment

**CONSEQUENCES OF EXPIRED CONTRACT:**
• The deceased will be moved directly to the vault
• This is per municipal cemetery policy
• Immediate action is required to prevent this

**URGENT CONTACT INFORMATION:**
• **Phone:** 0447980391 (call immediately)
• **Location:** 6 P. De Guzman St, Baliwag, 3006 Bulacan
• **Google Maps:** https://maps.app.goo.gl/4KwWmKv66PQ58NgVA
• **Website:** http://www.baliwag.gov.ph/

**This is a priority matter that cannot wait!**

Do not delay - contact the municipal hall immediately!''';
    }
    
    if (lowerQuestion.contains('vault information') || lowerQuestion.contains('vault')) {
      return '''🏛️ **Vault Information & Policy**

**What is the Vault?**
The vault is a secure storage facility where deceased remains are moved when contracts expire.

**Vault Policy:**
• **When:** Deceased are moved to vault when contracts expire
• **Why:** Per municipal cemetery policy for expired contracts
• **Location:** Within Baliwag Municipal Cemetery complex

**How to Prevent Vault Transfer:**
1. **Renew contracts before expiration**
2. **Pay outstanding balances promptly**
3. **Monitor contract expiration dates**
4. **Contact municipal hall for assistance**

**If Deceased is Already in Vault:**
• Contact municipal hall immediately: 0447980391
• Visit: 6 P. De Guzman St, Baliwag, 3006 Bulacan
• Bring required documents and payment
• Follow municipal hall procedures for retrieval

**Prevention is Key:**
• Contract duration: 5 years
• Renewal notifications: 1 month before expiration
• Renewal location: Baliwag Municipal Hall only

**URGENT:** If your contract has expired, contact 0447980391 immediately!

Need help checking your contract status?''';
    }
    
    if (lowerQuestion.contains('what happens when contract expires') || lowerQuestion.contains('contract expires')) {
      return '''📋 **What Happens When Contract Expires**

**Immediate Consequences:**
• The deceased will be moved directly to the vault
• This is automatic per municipal cemetery policy
• No grace period is provided

**Vault Transfer Process:**
1. **Automatic:** Happens when contract expires
2. **Notification:** Municipal hall will attempt to notify
3. **Storage:** Deceased remains stored securely in vault
4. **Access:** Limited access until contract is renewed

**How to Prevent This:**
• **Monitor expiration dates** in "View Profile" section
• **Renew contracts** 1 month before expiration
• **Renewal location:** Baliwag Municipal Hall only
• **Contact:** 0447980391 for assistance

**If Already Expired:**
• **URGENT ACTION REQUIRED**
• Contact municipal hall immediately: 0447980391
• Visit: 6 P. De Guzman St, Baliwag, 3006 Bulacan
• Bring payment and required documents

**Contract Details:**
• Duration: 5 years
• Renewal notifications: 1 month before expiration
• Renewal must be done at municipal hall

**⚠️ This is a serious matter requiring immediate attention!**

Need help checking your contract expiration date?''';
    }
    
    if (lowerQuestion.contains('emergency assistance') || lowerQuestion.contains('emergency help')) {
      return '''🚨 **Emergency Assistance**

**For Immediate Emergency Help:**

**Primary Emergency Contact:**
• **Phone:** 0447980391 (call immediately)
• **Available:** 24/7 for true emergencies
• **Location:** Baliwag Municipal Hall

**Emergency Situations:**
• Expired contracts (deceased in vault)
• Urgent tomb or burial issues
• Security concerns at cemetery
• Natural disasters affecting cemetery
• Medical emergencies at cemetery

**Municipal Hall Emergency Contact:**
• **Address:** 6 P. De Guzman St, Baliwag, 3006 Bulacan
• **Google Maps:** https://maps.app.goo.gl/4KwWmKv66PQ58NgVA

**Cemetery Emergency Location:**
• **Address:** XV3R+XJM, Baliwag, Bulacan
• **Google Maps:** https://maps.app.goo.gl/StQuQ4zeziKmziya8

**Non-Emergency Contact:**
• **Website:** http://www.baliwag.gov.ph/
• **Business Hours:** Contact 0447980391 for schedule

**⚠️ For expired contracts, this is an emergency situation requiring immediate action!**

Need immediate assistance right now?''';
    }

    // Default response for unmatched questions
    return '''🤖 **AI Assistant Response**

I understand you're asking: "$question"

For the most accurate and personalized response, I recommend:

1. **Check your profile:** Go to "View Profile" for your specific contract information
2. **Use app features:** Navigate through the app's sections for detailed information
3. **Contact directly:** Call 0447980391 for immediate assistance
4. **Visit municipal hall:** 6 P. De Guzman St, Baliwag, 3006 Bulacan

**Quick Access:**
• **Payments:** Use "Pay Contracts" section in this app
• **Contract Info:** Check "View Profile" section
• **Navigation:** Use "Navigate to Tomb" feature
• **Renewals:** Must be done at municipal hall

**Emergency:** If your contract has expired, contact 0447980391 immediately!

Is there something specific I can help you with?''';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1B5E20),
                Color(0xFF2E7D32),
              ],
            ),
          ),
        ),
        leading: Container(
          margin: EdgeInsets.only(left: 8),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 24,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            SizedBox(width: 12),
            Text(
              'AI Chat Support',
              style: GoogleFonts.interTight(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 8),
            child: IconButton(
              icon: Icon(
                Icons.refresh_rounded,
                color: Colors.white,
                size: 24,
              ),
              onPressed: () {
                setState(() {
                  _messages.clear();
                  _addWelcomeMessage();
                });
              },
            ),
          ),
        ],
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(56),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1B5E20),
                  Color(0xFF2E7D32),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF1B5E20).withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorPadding: EdgeInsets.symmetric(horizontal: 16),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white.withOpacity(0.7),
              labelStyle: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              tabs: [
                Tab(
                  icon: Icon(Icons.chat_rounded, size: 20),
                  text: 'Chat',
                ),
                Tab(
                  icon: Icon(Icons.flash_on_rounded, size: 20),
                  text: 'Quick Chat',
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildChatTab(),
          _buildQuickChatTab(),
        ],
      ),
    );
  }

  Widget _buildChatTab() {
    return Column(
      children: [
        // Chat messages
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF8F9FA),
                  Color(0xFFF1F8E9),
                  Color(0xFFE8F5E8),
                ],
                stops: [0.0, 0.6, 1.0],
              ),
            ),
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isLoading) {
                  return _buildTypingIndicator();
                }
                return _buildMessageBubble(_messages[index]);
              },
            ),
          ),
        ),
        
        // Message input
        Container(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF1B5E20).withOpacity(0.1),
                blurRadius: 20,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Color(0xFFE8F5E8),
                      width: 1,
                    ),
                  ),
                child: TextField(
                  controller: _messageController,
                  decoration: InputDecoration(
                    hintText: 'Ask me anything about the cemetery...',
                      hintStyle: GoogleFonts.inter(
                        color: Color(0xFF66BB6A).withOpacity(0.7),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    ),
                    style: GoogleFonts.inter(
                      color: Color(0xFF1B5E20),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: null,
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF1B5E20),
                      Color(0xFF2E7D32),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF1B5E20).withOpacity(0.3),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: _isLoading ? null : _sendMessage,
                    child: Icon(
                      _isLoading ? Icons.hourglass_empty : Icons.send_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }





  Widget _buildQuickChatTab() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF8F9FA),
            Color(0xFFF1F8E9),
          ],
        ),
      ),
      child: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1B5E20),
                  Color(0xFF2E7D32),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF1B5E20).withOpacity(0.4),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.flash_on_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quick Chat',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Get instant answers to common questions',
                            style: GoogleFonts.inter(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.touch_app_rounded,
                        color: Colors.white,
                        size: 16,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Tap any question to chat with AI',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 24),
          
          // Quick Chat Categories
          _buildQuickChatCategory(
            '🔍 Find Your Deceased Records',
            'Search and locate deceased persons',
            [
              'Show me my deceased records',
              'Where is [Name]?',
              'Find my registered deceased',
              'Search for deceased person',
            ],
          ),
          
          _buildQuickChatCategory(
            '💳 Your Contract Information',
            'View contract details and status',
            [
              'What are my contracts?',
              'What\'s my contract balance?',
              'When does my contract expire?',
              'Show me my contract details',
            ],
          ),
          
          _buildQuickChatCategory(
            '🗺️ Navigation Help',
            'Get directions and location help',
            [
              'How do I get to my tomb location?',
              'Navigate to tomb location',
              'Show me directions',
              'Where is the cemetery?',
            ],
          ),
          
          _buildQuickChatCategory(
            '💰 Payment & Renewal',
            'Payment and contract renewal information',
            [
              'Where do I pay my balance?',
              'When do I need to renew?',
              'How much do I owe?',
              'How to pay my contract?',
            ],
          ),
          
          _buildQuickChatCategory(
            '📞 Contact & Support',
            'Get contact information and support',
            [
              'What is your contact number?',
              'Where is the municipal hall?',
              'What are your operating hours?',
              'Emergency contact information',
            ],
          ),
          
          _buildQuickChatCategory(
            '⚠️ Urgent Matters',
            'Important notices and urgent information',
            [
              'My contract has expired',
              'Vault information',
              'What happens when contract expires?',
              'Emergency assistance',
            ],
          ),
          
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildQuickChatCategory(String title, String subtitle, List<String> questions) {
    return Container(
      margin: EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Color(0xFFFAFFFA),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF1B5E20).withOpacity(0.1),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.white,
            blurRadius: 1,
            offset: Offset(0, 1),
          ),
        ],
        border: Border.all(
          color: Color(0xFFE8F5E8),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1B5E20).withOpacity(0.05),
                  Color(0xFF2E7D32).withOpacity(0.02),
                ],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    color: Color(0xFF1B5E20),
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    color: Color(0xFF66BB6A),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: questions.map((question) => _buildQuickChatQuestion(question)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickChatQuestion(String question) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _sendQuickChatMessage(question),
          child: Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF8F9FA),
                  Color(0xFFF1F8E9),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Color(0xFFE8F5E8),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF1B5E20).withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Color(0xFF66BB6A),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    question,
                    style: GoogleFonts.inter(
                      color: Color(0xFF1B5E20),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Color(0xFF66BB6A).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.chat_rounded,
                    color: Color(0xFF66BB6A),
                    size: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    // Special handling for welcome message with suggestions
    if (message.text == "welcome_message_with_suggestions") {
      return _buildWelcomeMessage();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: message.isUser 
            ? MainAxisAlignment.end 
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF1B5E20),
                    Color(0xFF2E7D32),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF1B5E20).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            SizedBox(width: 12),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: message.isUser
                    ? Color(0xFF1B5E20)
                    : Colors.white,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: message.isUser ? Radius.circular(20) : Radius.circular(4),
                  bottomRight: message.isUser ? Radius.circular(4) : Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: message.isUser 
                        ? Color(0xFF1B5E20).withOpacity(0.2)
                        : Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
                border: message.isUser ? null : Border.all(
                  color: Color(0xFFE8F5E8),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: GoogleFonts.inter(
                      color: message.isUser
                          ? Colors.white
                          : Color(0xFF1B5E20),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    _formatTime(message.timestamp),
                    style: GoogleFonts.inter(
                      color: message.isUser
                          ? Colors.white.withOpacity(0.8)
                          : Color(0xFF66BB6A),
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) ...[
            SizedBox(width: 12),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF66BB6A),
                    Color(0xFF81C784),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF66BB6A).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.person_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1B5E20),
                  Color(0xFF2E7D32),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF1B5E20).withOpacity(0.3),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          SizedBox(width: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20).copyWith(
                bottomLeft: Radius.circular(4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: Color(0xFFE8F5E8),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF1B5E20),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'AI is typing...',
                  style: GoogleFonts.inter(
                    color: Color(0xFF66BB6A),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }





  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${timestamp.day}/${timestamp.month} ${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
  }

  Widget _buildWelcomeMessage() {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // AI Avatar
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1B5E20),
                  Color(0xFF2E7D32),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          SizedBox(width: 12),
          // Welcome Message Container
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16).copyWith(
                  bottomLeft: Radius.circular(4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: Color(0xFFE8F5E8),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Header
                  Row(
                    children: [
                      Text(
                        '👋',
                        style: TextStyle(fontSize: 20),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Welcome to the Baliwag Municipal Cemetery!',
                          style: GoogleFonts.interTight(
                            color: Color(0xFF1B5E20),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'I\'m your AI assistant to help you find deceased persons and answer your contract questions.',
                    style: GoogleFonts.inter(
                      color: Color(0xFF424242),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  // Suggested Questions Categories
                  _buildSuggestedCategory(
                    icon: '🔍',
                    title: 'Find Your Deceased Records',
                    questions: [
                      'Show me my deceased records',
                      'Where is [Name]?',
                      'Find my registered deceased',
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  _buildSuggestedCategory(
                    icon: '💳',
                    title: 'Your Contract Information',
                    questions: [
                      'What are my contracts?',
                      'What\'s my contract balance?',
                      'When does my contract expire?',
                      'Show me my contract details',
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  _buildSuggestedCategory(
                    icon: '🗺️',
                    title: 'Navigation Help',
                    questions: [
                      'How do I get to my tomb location?',
                      'Navigate to tomb location',
                      'Show me directions',
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  _buildSuggestedCategory(
                    icon: '💰',
                    title: 'Payment & Renewal',
                    questions: [
                      'Where do I pay my balance?',
                      'When do I need to renew?',
                      'How much do I owe?',
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestedCategory({
    required String icon,
    required String title,
    required List<String> questions,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              icon,
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.inter(
                color: Color(0xFF1B5E20),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        ...questions.map((question) => _buildSuggestedQuestion(question)).toList(),
      ],
    );
  }

  Widget _buildSuggestedQuestion(String question) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _messageController.text = question;
            _sendMessage();
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Color(0xFFE8F5E8),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.touch_app_rounded,
                  color: Color(0xFF66BB6A).withOpacity(0.6),
                  size: 14,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    question,
                    style: GoogleFonts.inter(
                      color: Color(0xFF424242),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
