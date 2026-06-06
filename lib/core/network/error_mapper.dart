import 'package:dio/dio.dart';
import '../error/app_exception.dart';

AppException mapDioException(DioException e) {
  return switch (e.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.sendTimeout =>
      const NetworkException('Kết nối quá thời gian. Vui lòng thử lại.'),
    DioExceptionType.connectionError =>
      const NetworkException('Không có kết nối mạng. Vui lòng kiểm tra lại.'),
    DioExceptionType.badResponse => switch (e.response?.statusCode) {
        400 => ServerException(_extractMessage(e) ?? 'Dữ liệu không hợp lệ.', statusCode: 400),
        401 => const UnauthorizedException('Phiên đăng nhập hết hạn.'),
        403 => const ForbiddenException('Bạn không có quyền thực hiện thao tác này.'),
        404 => NotFoundException(_extractMessage(e) ?? 'Không tìm thấy dữ liệu.'),
        500 || 502 || 503 => const ServerException('Lỗi máy chủ. Vui lòng thử lại sau.'),
        _ => ServerException(
            _extractMessage(e) ?? 'Đã có lỗi xảy ra.',
            statusCode: e.response?.statusCode,
          ),
      },
    _ => UnknownException(e.message ?? 'Đã có lỗi không xác định.'),
  };
}

String? _extractMessage(DioException e) {
  try {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      return data['message'] as String? ?? data['error'] as String?;
    }
  } catch (_) {}
  return null;
}
