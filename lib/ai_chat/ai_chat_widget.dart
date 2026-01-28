import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/ai_chat_service.dart';
import 'ai_chat_model.dart';

export 'ai_chat_model.dart';

class AiChatWidget extends StatefulWidget {
  const AiChatWidget({Key? key}) : super(key: key);

  static String routeName = 'ai-chat';
  static String routePath = '/ai-chat';

  @override
  _AiChatWidgetState createState() => _AiChatWidgetState();
}

class _AiChatWidgetState extends State<AiChatWidget> with TickerProviderStateMixin {
  late AiChatModel _model;
  late AIChatService _aiService;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  List<ChatMessage> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _model = AiChatModel();
    _aiService = AIChatService();
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _model.dispose();
    _messageController.dispose();
    _scrollController.dispose();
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
        // Get kiosk navigation context data
        final kioskContext = await _aiService.getKioskNavigationContext();
        final navigationInfo = _aiService.getNavigationInfo();
        
        // Check if user is asking for specific searches
        String? searchResults;
        if (_isSearchQuery(userMessage)) {
          searchResults = await _performSearch(userMessage);
        }
        
        // Build enhanced context
        final contextString = [
          'Kiosk Navigation: $kioskContext',
          'Navigation Info: $navigationInfo',
          if (searchResults != null) 'Search Results: $searchResults',
        ].join('\n\n');
        
        // Generate AI response
        final response = await _aiService.generateResponse(
          userMessage,
          context: contextString,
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
                Color(0xFF388E3C),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF1B5E20).withOpacity(0.3),
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
        ),
        leading: Container(
          margin: EdgeInsets.only(left: 8),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () async {
                context.pop();
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.25),
                    Colors.white.withOpacity(0.15),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'AI Chat Support',
                  style: GoogleFonts.interTight(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'Your intelligent assistant',
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 8),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  setState(() {
                    _messages.clear();
                    _addWelcomeMessage();
                  });
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.refresh_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
        ],
        centerTitle: false,
      ),
      body: Column(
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
              child: Stack(
                children: [
                  // Decorative background pattern
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Color(0xFF1B5E20).withOpacity(0.05),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 100,
                    left: 30,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Color(0xFF2E7D32).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  // Chat content
                  ListView.builder(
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
                ],
              ),
            ),
          ),
          
          // Message input
          Container(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white,
                  Color(0xFFFAFAFA),
                ],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF1B5E20).withOpacity(0.15),
                  blurRadius: 25,
                  offset: Offset(0, -8),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFF8F9FA),
                          Color(0xFFF1F8E9),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: Color(0xFFE8F5E8),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF1B5E20).withOpacity(0.08),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask me anything about the cemetery...',
                        hintStyle: GoogleFonts.inter(
                          color: Color(0xFF66BB6A).withOpacity(0.7),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        prefixIcon: Container(
                          margin: EdgeInsets.only(left: 8, right: 4),
                          child: Icon(
                            Icons.chat_bubble_outline_rounded,
                            color: Color(0xFF66BB6A).withOpacity(0.6),
                            size: 20,
                          ),
                        ),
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
                SizedBox(width: 16),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF1B5E20),
                        Color(0xFF2E7D32),
                        Color(0xFF388E3C),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF1B5E20).withOpacity(0.4),
                        blurRadius: 16,
                        offset: Offset(0, 6),
                      ),
                      BoxShadow(
                        color: Colors.white.withOpacity(0.1),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(26),
                      onTap: _isLoading ? null : _sendMessage,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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

  Widget _buildWelcomeMessage() {
    return Padding(
      padding: EdgeInsets.only(bottom: 24),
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
          // Welcome Message Container
          Expanded(
            child: Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: Radius.circular(4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: Offset(0, 8),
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
                        style: TextStyle(fontSize: 24),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Welcome to the Baliwag Municipal Cemetery!',
                          style: GoogleFonts.interTight(
                            color: Color(0xFF1B5E20),
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'I\'m your AI assistant to help you find deceased persons and answer your contract questions.',
                    style: GoogleFonts.inter(
                      color: Color(0xFF424242),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 24),
                  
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
                  
                  SizedBox(height: 20),
                  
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
                  
                  SizedBox(height: 20),
                  
                  _buildSuggestedCategory(
                    icon: '🗺️',
                    title: 'Navigation Help',
                    questions: [
                      'How do I get to my tomb location?',
                      'Navigate to tomb location',
                      'Show me directions',
                    ],
                  ),
                  
                  SizedBox(height: 20),
                  
                  _buildSuggestedCategory(
                    icon: '💰',
                    title: 'Payment & Renewal',
                    questions: [
                      'Where do I pay my balance?',
                      'When do I need to renew?',
                      'How much do I owe?',
                    ],
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Important Information
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color(0xFFE8F5E8),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Important Information',
                          style: GoogleFonts.inter(
                            color: Color(0xFF1B5E20),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 8),
                        _buildInfoItem('• All contracts are valid for 5 years'),
                        _buildInfoItem('• Renewals and payments at Baliwag Municipal Hall'),
                        _buildInfoItem('• Notification sent 1 month before expiration'),
                      ],
                    ),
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
      margin: EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            _messageController.text = question;
            _sendMessage();
          },
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF8F9FA),
                  Color(0xFFF1F8E9),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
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
                Icon(
                  Icons.touch_app_rounded,
                  color: Color(0xFF66BB6A).withOpacity(0.7),
                  size: 16,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    question,
                    style: GoogleFonts.inter(
                      color: Color(0xFF424242),
                      fontSize: 14,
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

  Widget _buildInfoItem(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: Color(0xFF757575),
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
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

  bool _isSearchQuery(String query) {
    final searchKeywords = ['search', 'find', 'look for', 'show me', 'list', 'who is', 'where is'];
    final contractKeywords = [
      'contract', 'renew', 'renewal', 'payment', 'balance', 'expire', 'duration',
      'leessee', 'tomb', 'location', 'amount', 'status', 'years', 'municipal hall',
      'pay', 'owe', 'due', 'active', 'expired', 'expiration'
    ];
    final lowerQuery = query.toLowerCase();
    
    // Check for search keywords OR contract keywords
    return searchKeywords.any((keyword) => lowerQuery.contains(keyword)) ||
           contractKeywords.any((keyword) => lowerQuery.contains(keyword));
  }

  Future<String> _performSearch(String query) async {
    try {
      final lowerQuery = query.toLowerCase();
      
      // Check if it's a contract-related question
      final contractKeywords = ['contract', 'renew', 'renewal', 'payment', 'balance', 'expire', 'duration', 'how long'];
      final isContractQuery = contractKeywords.any((keyword) => lowerQuery.contains(keyword));
      
      if (isContractQuery) {
        return _getContractInformation(lowerQuery);
      }
      
      // Otherwise, search for deceased persons
      final words = lowerQuery.split(' ');
      final searchTerms = words.where((word) => 
        word.length > 2 && 
        !['the', 'and', 'for', 'are', 'can', 'you', 'how', 'what', 'where', 'who'].contains(word)
      ).toList();
      
      if (searchTerms.isEmpty) return 'No specific search terms found.';
      
      final searchTerm = searchTerms.first;
      
      // Search deceased for navigation
      final deceasedResults = await _aiService.searchDeceasedForNavigation(searchTerm);
      
      final results = <String>[];
      
      if (deceasedResults.isNotEmpty) {
        results.add('Deceased Persons Found for Navigation:');
        for (final record in deceasedResults.take(5)) {
          results.add('- ${record['name']} - ${record['section']} (${record['street']})');
        }
        
        if (deceasedResults.length == 1) {
          final person = deceasedResults.first;
          results.add('\nNavigation Instructions:');
          results.add('📍 Location: ${person['section']} on ${person['street']}');
          results.add('🚶 Route: Use ${person['navigationRoute']} to navigate there');
        }
      }
      
      return results.isEmpty ? 'No deceased persons found for "$searchTerm".' : results.join('\n');
    } catch (e) {
      return 'Error performing search: ${e.toString()}';
    }
  }

  String _getContractInformation(String query) {
    if (query.contains('how long') || query.contains('duration')) {
      return '''💳 **Contract Duration Information**

All cemetery contracts have a duration of **5 years** from the date of issuance.

📅 **Important Details:**
• Contract Period: 5 years
• Renewal Required: After 5 years
• Notification: You'll receive a reminder 1 month before expiration
• Renewal Location: Baliwag Municipal Hall''';
    } else if (query.contains('renew') || query.contains('renewal')) {
      return '''🔄 **Contract Renewal Information**

**Renewal Process:**
• Location: **Baliwag Municipal Hall**
• When: Before your 5-year contract expires
• Notification: You'll receive a reminder 1 month before expiration

**What to bring:**
• Valid ID
• Original contract documents
• Payment for renewal fees

📍 **Baliwag Municipal Hall**
Visit during regular office hours for renewal processing.''';
    } else if (query.contains('payment') || query.contains('balance')) {
      return '''💰 **Payment & Balance Information**

**For balance payments and inquiries:**
• Location: **Baliwag Municipal Hall**
• Services: Balance checking, payment processing
• Office Hours: Regular municipal office hours

**Payment Options:**
Visit Baliwag Municipal Hall for current payment methods and balance information.

📍 **Note:** All contract-related payments must be processed at the Municipal Hall.''';
    } else {
      return '''💳 **General Contract Information**

**Contract Details:**
• Duration: **5 years**
• Renewal: Required after 5 years
• Notifications: Sent 1 month before expiration
• Renewal & Payments: **Baliwag Municipal Hall**

**Need Help?**
Visit Baliwag Municipal Hall for:
• Contract renewals
• Balance payments
• Payment inquiries
• Administrative assistance''';
    }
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
