import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
 
  static const String baseUrl = 'http://localhost:8000/api';
  // For Android emulator: 'http://10.0.2.2:8000/api'
  
  static String? _token;

  // Set token after login
  static void setToken(String token) {
    _token = token;
  }

  // Get headers with token
  static Map<String, String> _headers() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (_token != null) 'Authorization': 'Bearer $_token',
    };
  }

  // AUTHENTICATION
  static Future<Map<String, dynamic>> register({
    required String name,
    required String username,
    required String email,
    required String phone,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: _headers(),
      body: jsonEncode({
        'name': name,
        'username': username,
        'email': email,
        'phone': phone,
        'password': password,
      }),
    );

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      _token = data['token'];
      return data;
    } else {
      throw Exception('Registration failed: ${response.body}');
    }
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: _headers(),
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _token = data['token'];
      return data;
    } else {
      throw Exception('Login failed: ${response.body}');
    }
  }

  static Future<void> logout() async {
    await http.post(
      Uri.parse('$baseUrl/logout'),
      headers: _headers(),
    );
    _token = null;
  }

  static Future<Map<String, dynamic>> getUser() async {
    final response = await http.get(
      Uri.parse('$baseUrl/user'),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to get user');
    }
  }

  // PRODUCTS
  static Future<List<dynamic>> getProducts({String? search, String? season}) async {
    var url = '$baseUrl/products';
    if (search != null || season != null) {
      url += '?';
      if (search != null) url += 'search=$search&';
      if (season != null) url += 'season=$season';
    }

    final response = await http.get(
      Uri.parse(url),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load products');
    }
  }

  // LISTINGS
  static Future<List<dynamic>> getListings({String? search}) async {
    var url = '$baseUrl/listings';
    if (search != null) url += '?search=$search';

    final response = await http.get(
      Uri.parse(url),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load listings');
    }
  }

  static Future<Map<String, dynamic>> createListing({
    required String title,
    required String description,
    required double price,
    required String location,
    required String deliveryMethod,
    required int quantity,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/listings'),
      headers: _headers(),
      body: jsonEncode({
        'title': title,
        'description': description,
        'price': price,
        'location': location,
        'delivery_method': deliveryMethod,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create listing');
    }
  }

  // ORDERS
  static Future<List<dynamic>> getReceivedOrders() async {
    final response = await http.get(
      Uri.parse('$baseUrl/orders/received'),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load received orders');
    }
  }

  static Future<List<dynamic>> getPlacedOrders() async {
    final response = await http.get(
      Uri.parse('$baseUrl/orders/placed'),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load placed orders');
    }
  }

  static Future<Map<String, dynamic>> createOrder({
    required int listingId,
    required String deliveryMethod,
    String? deliveryAddress,
    int? quantity,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/orders'),
      headers: _headers(),
      body: jsonEncode({
        'listing_id': listingId,
        'delivery_method': deliveryMethod,
        'delivery_address': deliveryAddress,
        'quantity': quantity ?? 1,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create order: ${response.body}');
    }
  }

  static Future<void> markNotificationAsRead(int id) async {
    // Mock - just return
    await Future.delayed(const Duration(milliseconds: 100));
    return;
  }

  // CHATS
  static Future<List<dynamic>> getChats() async {
    final response = await http.get(
      Uri.parse('$baseUrl/chats'),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load chats');
    }
  }

  static Future<Map<String, dynamic>> getChatMessages(int chatId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/chats/$chatId'),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load messages');
    }
  }

  static Future<void> sendMessage(int chatId, String content) async {
    await http.post(
      Uri.parse('$baseUrl/chats/$chatId/messages'),
      headers: _headers(),
      body: jsonEncode({'content': content}),
    );
  }

  // POSTS
  static Future<List<dynamic>> getPosts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/posts'),
      headers: _headers(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load posts');
    }
  }

  static Future<void> createPost({
    String? content,
    String? imageUrl,
  }) async {
    await http.post(
      Uri.parse('$baseUrl/posts'),
      headers: _headers(),
      body: jsonEncode({
        'content': content,
        'image_url': imageUrl,
      }),
    );
  }

  // Update order status
  static Future<Map<String, dynamic>> updateOrderStatus(int orderId, String status) async {
    final response = await http.put(
      Uri.parse('$baseUrl/orders/$orderId'),
      headers: _headers(),
      body: jsonEncode({
        'status': status,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to update order status');
    }
  }
}

