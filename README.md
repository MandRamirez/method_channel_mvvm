# [ATIVIDADE 2] MethodChannel

Este projeto implementa a comunicação entre Flutter e código nativo **Android** via **MethodChannel**.
Arquitetura **MVVM** com dois botões na tela principal:

- **Mostrar Toast** → executa um método nativo que exibe um *Toast* curto.  
- **Mostrar AlertDialog** → executa um método nativo que abre um *AlertDialog* com **OK**.

## Estrutura do código

\\\
lib/
 ├─ main.dart
 ├─ services/native_bridge.dart
 └─ viewmodel/method_channel_view_model.dart

android/app/src/main/kotlin/.../MainActivity.kt
\\\

## Demonstração

> Adicione uma captura em **docs/images/screenshot.png**

![screenshot](docs/images/screenshot.png)

## Como executar

\\\ash
flutter pub get
flutter run -d <id_do_dispositivo>
\\\

Para web (sem integração nativa): \lutter run -d edge\.

## Licença
Distribuído sob a licença **MIT** — veja [LICENSE.md](LICENSE.md).
