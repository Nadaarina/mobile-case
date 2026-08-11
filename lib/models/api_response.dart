/// Wrapper class untuk menangani standarisasi respons API dari Backend.
/// Menerima tipe data Generic [T] yang mewakili payload "data".

class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data; // Bisa berupa List, Object tunggal, atau null

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
  });

  /// Factory untuk memudahkan konversi JSON ke dalam struktur ApiResponse
  /// Function [fromJsonT] digunakan untuk mem-parsing isi dari field "data"
  factory ApiResponse.fromJson(
    Map<String, dynamic> json, 
    T Function(dynamic)? fromJsonT
  ) {
    return ApiResponse<T>(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? 'Terjadi kesalahan tidak dikenal',
      // Memeriksa apakah data ada dan fungsi parser disediakan
      data: json['data'] != null && fromJsonT != null 
          ? fromJsonT(json['data']) 
          : null,
    );
  }
}
