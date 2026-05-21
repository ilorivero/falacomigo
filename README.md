# Fala Comigo

Aplicativo Flutter para transcricao de voz em texto, com foco em portugues do Brasil (`pt_BR`).

## Visao Geral

O app permite iniciar e parar a captacao de voz e mostra a transcricao em tempo real na tela.

Principais comportamentos:
- Solicita permissao de microfone em tempo de execucao.
- Inicia reconhecimento de fala com resultados parciais.
- Tenta reiniciar automaticamente a escuta quando o Android interrompe o listener.

## Stack Tecnologica

- Flutter (SDK Dart ^3.11.5)
- speech_to_text
- permission_handler

## Estrutura Relevante

- `lib/main.dart`: app principal, UI e logica de reconhecimento de voz.
- `docs/DOCUMENTACAO.md`: documentacao tecnica detalhada e analise do codigo.
- `test/widget_test.dart`: teste de widget (atualmente desatualizado em relacao a UI real).

## Como Executar

### 1. Instalar dependencias

```bash
flutter pub get
```

### 2. Rodar em modo debug

```bash
flutter run
```

## Permissoes Necessarias

### Android

Verifique se existe esta permissao em `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
```

### iOS

Verifique se existe descricao de uso de microfone em `ios/Runner/Info.plist`:

- Chave: `NSMicrophoneUsageDescription`

## Como Usar

1. Abra o app.
2. Toque em **Falar** para iniciar a captacao.
3. Fale normalmente; a transcricao aparecera no campo de texto.
4. Toque em **Parar** para interromper.

## Estado Atual de Testes

Resultado mais recente:
- `flutter test`: falhou.

Motivo:
- O teste atual ainda valida um contador padrao do template Flutter, mas a interface foi substituida pela tela de transcricao de voz.

## Limitacoes Conhecidas

- O `TextEditingController` e recriado a cada `build`.
- O callback de erro do reconhecimento (`onError`) nao exibe feedback para o usuario.
- O projeto ainda nao possui testes aderentes ao fluxo de reconhecimento de fala.

## Melhorias Recomendadas

- Refatorar controller para ser persistente no estado e descartar em `dispose`.
- Exibir mensagens de erro amigaveis na interface.
- Atualizar os testes de widget para refletir a tela atual.
- Separar logica de speech em uma camada de servico para facilitar manutencao e testes.

## Documentacao Completa

Para detalhes tecnicos completos, consulte:
- `docs/DOCUMENTACAO.md`
