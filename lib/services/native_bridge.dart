import 'package:flutter/services.dart';

class NativeBridge {
  static const MethodChannel _channel =
      MethodChannel('com.example.method_channel');

  Future<void> showToast(String message) async {
    await _channel.invokeMethod('showToast', {'message': message});
  }

  Future<void> showAlert({
    required String title,
    required String message,
    String okText = 'OK',
  }) async {
    await _channel.invokeMethod('showAlert', {
      'title': title,
      'message': message,
      'okText': okText,
    });
  }
}
