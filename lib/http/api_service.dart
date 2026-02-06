import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'http://172.30.69.241:8080';

  // ══════════════════════════════════════
  // 회원가입: POST /api/users/signup
  // ══════════════════════════════════════
  /// Request body:
  /// {
  ///   "email": "user@example.com",
  ///   "password": "plainPassword123",
  ///   "name": "홍길동",
  ///   "birth_date": "1995-05-20",
  ///   "gender": "MALE",
  ///   "role": "MENTEE"
  /// }
  ///
  /// Response 200:
  /// { "id": 1, "message": "회원가입이 완료되었습니다." }
  static Future<ApiResult> signup({
    required String email,
    required String password,
    required String name,
    required String birthDate,
    required String gender,
    required String role,
  }) async {
    final url = Uri.parse('$_baseUrl/api/users/signup');

    try {
      final response = await http
          .post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'name': name,
          'birth_date': birthDate,
          'gender': gender.toUpperCase(), // MALE / FEMALE
          'role': role.toUpperCase(),     // MENTEE / MENTOR
        }),
      )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResult.success(data: body);
      } else {
        return ApiResult.failure(
          message: body['message'] ?? '회원가입에 실패했습니다.',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResult.failure(message: '서버에 연결할 수 없습니다.\n$e');
    }
  }

  // ══════════════════════════════════════
  // 로그인: POST /api/users/login
  // ══════════════════════════════════════
  /// Request body:
  /// {
  ///   "email": "user@example.com",
  ///   "password": "plainPassword123"
  /// }
  ///
  /// Response 200:
  /// {
  ///   "id": 1,
  ///   "email": "user@example.com",
  ///   "name": "홍길동",
  ///   "role": "MENTEE",
  ///   "token": "..." (optional)
  /// }
  static Future<ApiResult> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$_baseUrl/api/users/login');

    try {
      final response = await http
          .post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResult.success(data: body);
      } else {
        return ApiResult.failure(
          message: body['message'] ?? '로그인에 실패했습니다.',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResult.failure(message: '서버에 연결할 수 없습니다.\n$e');
    }
  }
  // ══════════════════════════════════════
  // 로그아웃: POST /api/users/logout
  // ══════════════════════════════════════
  /// Response 200:
  /// { "message": "로그아웃 되었습니다." }
  static Future<ApiResult> logout() async {
    final url = Uri.parse('$_baseUrl/api/users/logout');

    try {
      final response = await http
          .post(url, headers: {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResult.success(data: body);
      } else {
        return ApiResult.failure(
          message: body['message'] ?? '로그아웃에 실패했습니다.',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResult.failure(message: '서버에 연결할 수 없습니다.\n$e');
    }
  }
  // ══════════════════════════════════════
  // 멘토 프로필 생성/수정: POST /api/mentors/profile
  // ══════════════════════════════════════

  // ══════════════════════════════════════
  // 프로필 조회: GET /api/users/{id}/profile
  // ══════════════════════════════════════
  /// Response 200:
  /// {
  ///   "id": 1, "user_id": 1, "name": "홍길동",
  ///   "email": "mentor@example.com",
  ///   "birth_date": "1990-01-01", "gender": "MALE", "role": "MENTOR",
  ///   "tech_stack": "Spring, Java, MySQL",
  ///   "price": 50000, "company": "네이버",
  ///   "github_url": "https://github.com/mentor",
  ///   "mentoring_count": 0
  /// }
  static Future<ApiResult> getProfile(int userId) async {
    final url = Uri.parse('$_baseUrl/api/users/$userId/profile');

    try {
      final response = await http
          .get(url, headers: {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ApiResult.success(data: body);
      } else {
        return ApiResult.failure(
          message: body['message'] ?? '프로필 조회에 실패했습니다.',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResult.failure(message: '서버에 연결할 수 없습니다.\n$e');
    }
  }
  /// Request body:
  /// {
  ///   "tech_stack": "Spring, Java, MySQL",
  ///   "price": 50000,
  ///   "company": "네이버",
  ///   "github_url": "https://github.com/mentor"
  /// }
  ///
  /// Response 200:
  /// { "id": 1, "user_id": 12, "message": "멘토 프로필 생성이 되었습니다." }
  static Future<ApiResult> updateMentorProfile({
    required String techStack,
    required int price,
    required String company,
    required String githubUrl,
  }) async {
    final url = Uri.parse('$_baseUrl/api/mentors/profile');

    try {
      final response = await http
          .post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'tech_stack': techStack,
          'price': price,
          'company': company,
          'github_url': githubUrl,
        }),
      )
          .timeout(const Duration(seconds: 10));

      final body = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResult.success(data: body);
      } else {
        return ApiResult.failure(
          message: body['message'] ?? '프로필 수정에 실패했습니다.',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      return ApiResult.failure(message: '서버에 연결할 수 없습니다.\n$e');
    }
  }
}
class ApiResult {
  final bool isSuccess;
  final Map<String, dynamic>? data;
  final String? message;
  final int? statusCode;

  ApiResult._({
    required this.isSuccess,
    this.data,
    this.message,
    this.statusCode,
  });

  factory ApiResult.success({Map<String, dynamic>? data}) =>
      ApiResult._(isSuccess: true, data: data);

  factory ApiResult.failure({String? message, int? statusCode}) =>
      ApiResult._(isSuccess: false, message: message, statusCode: statusCode);
}