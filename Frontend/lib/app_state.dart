import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  // Singleton pattern
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  // User profile
  String _name = 'User Name';
  String _username = 'username';
  String _email = 'user@email.com';
  String _phone = '+961 12 345 678';
  String _password = 'password';

  // Getters
  String get name => _name;
  String get username => _username;
  String get userName => _username;
  String get email => _email;
  String get phone => _phone;
  String get password => _password;

  // Setters
  void setName(String value) {
    _name = value;
    notifyListeners();
  }

  void setUsername(String value) {
    _username = value;
    notifyListeners();
  }

  void setEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void setPhone(String value) {
    _phone = value;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  void updateProfile({
    String? name,
    String? username,
    String? email,
    String? phone,
    String? password,
  }) {
    if (name != null) _name = name;
    if (username != null) _username = username;
    if (email != null) _email = email;
    if (phone != null) _phone = phone;
    if (password != null) _password = password;
    notifyListeners();
  }

  // Chat read status
  final Map<int, bool> _chatReadStatus = {
    1: true,
    2: false,
    3: true,
  };

  Map<int, bool> get chatReadStatus => _chatReadStatus;

  void setChatRead(int chatId, bool isRead) {
    _chatReadStatus[chatId] = isRead;
    notifyListeners();
  }

  bool isChatUnread(int chatId) {
    return _chatReadStatus[chatId] == false;
  }

  void markChatAsRead(int chatId) {
    _chatReadStatus[chatId] = true;
    notifyListeners();
  }

  // Notification read status
  final Map<int, bool> _notificationReadStatus = {};

  Map<int, bool> get notificationReadStatus => _notificationReadStatus;

  void setNotificationRead(int notificationId, bool isRead) {
    _notificationReadStatus[notificationId] = isRead;
    notifyListeners();
  }

  void initializeNotifications(List<dynamic> notifications) {
    _notificationReadStatus.clear();
    for (var notif in notifications) {
      final id = notif['id'] as int;
      final isRead = notif['is_read'] == true || notif['is_read'] == 1;
      _notificationReadStatus[id] = isRead;
    }
    notifyListeners();
  }

  // Chat messages
  final Map<int, List<ChatMessage>> _chatMessages = {
    1: [
      ChatMessage(
        senderId: 2,
        senderName: 'User 1',
        content: 'Hello!',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      ChatMessage(
        senderId: 1,
        senderName: 'Me',
        content: 'Hi there!',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isRead: true,
      ),
    ],
    2: [
      ChatMessage(
        senderId: 3,
        senderName: 'User 2',
        content: 'Are you available?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        isRead: false,
      ),
    ],
    3: [
      ChatMessage(
        senderId: 4,
        senderName: 'User 3',
        content: 'Thanks for your help!',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ],
  };

  Map<int, List<ChatMessage>> get chatMessages => _chatMessages;

  void addChatMessage(int chatId, ChatMessage message) {
    if (_chatMessages.containsKey(chatId)) {
      _chatMessages[chatId]!.add(message);
    } else {
      _chatMessages[chatId] = [message];
    }
    notifyListeners();
  }

  void markChatMessagesAsRead(int chatId) {
    if (_chatMessages.containsKey(chatId)) {
      for (var message in _chatMessages[chatId]!) {
        message.isRead = true;
      }
      setChatRead(chatId, true);
    }
  }

  // Posts
  final List<Post> _posts = [];

  List<Post> get posts => _posts;

  void addPost({required String content, String? imagePath}) {
    final newPost = Post(
      id: DateTime.now().millisecondsSinceEpoch,
      userName: _name,
      content: content,
      imagePath: imagePath,
      timestamp: DateTime.now(),
    );
    
    _posts.insert(0, newPost); // Add to beginning
    notifyListeners();
  }

  void deletePost(int postId) {
    _posts.removeWhere((post) => post.id == postId);
    notifyListeners();
  }
}

class ChatMessage {
  final int senderId;
  final String senderName;
  final String content;
  final DateTime timestamp;
  bool isRead;

  ChatMessage({
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
    this.isRead = false,
  });
}

class Post {
  final int id;
  final String userName;
  final String content;
  final String? imagePath;
  final DateTime timestamp;

  Post({
    required this.id,
    required this.userName,
    required this.content,
    this.imagePath,
    required this.timestamp,
  });
}