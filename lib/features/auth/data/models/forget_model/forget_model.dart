class ForgetModel {
  final int code;
  final String message;

  ForgetModel({
    required this.code,
    required this.message,
  });

  factory ForgetModel.fromJson(Map<String, dynamic> json) {
    return ForgetModel(
      code: json['code'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'message': message,
    };
  }
}
