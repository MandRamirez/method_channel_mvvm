import '../services/native_bridge.dart';

class MethodChannelViewModel {
  final NativeBridge _bridge;

  MethodChannelViewModel(this._bridge);

  Future<void> onShowToastPressed() async {
    await _bridge.showToast('Olá do código nativo! (Toast curto)');
  }

  Future<void> onShowAlertPressed() async {
    await _bridge.showAlert(
      title: 'Alerta nativo',
      message: 'Este AlertDialog veio do Android (Kotlin).',
      okText: 'OK',
    );
  }
}
