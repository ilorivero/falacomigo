# Documentacao Tecnica - Fala Comigo

## 1. Visao Geral
Fala Comigo e um aplicativo Flutter simples de transcricao de voz em tempo real para texto, focado em portugues do Brasil (`pt_BR`).

O app:
- Solicita permissao de microfone em tempo de execucao.
- Inicializa o mecanismo de reconhecimento de fala.
- Mantem escuta continua com reinicializacao automatica quando o servico para no Android.
- Exibe a transcricao no campo de texto da interface.

## 2. Arquitetura Atual
A aplicacao esta concentrada em um unico arquivo principal:
- `lib/main.dart`

Estrutura de classes:
- `MyApp` (StatelessWidget): configura `MaterialApp`.
- `SpeechPage` (StatefulWidget): tela principal.
- `_SpeechPageState`: estado da captura de voz e atualizacao da UI.

Fluxo principal:
1. Usuario toca em "Falar".
2. App valida permissao de microfone.
3. App inicializa `SpeechToText`.
4. App inicia escuta com `partialResults: true`.
5. Texto reconhecido atualiza `_text`.
6. Se o servico retornar status `done`/`notListening` e a escuta estiver ativa, o app reinicia a escuta automaticamente.
7. Usuario toca em "Parar" para interromper.

## 3. Dependencias
Definidas em `pubspec.yaml`:
- `speech_to_text`: reconhecimento de fala.
- `permission_handler`: gestao de permissao de microfone.
- `cupertino_icons`: icones de suporte.

## 4. Comportamento Funcional
### 4.1 Escuta
Metodo `_startListening()` configura:
- `localeId: "pt_BR"`
- `partialResults: true`
- `listenFor: 5 minutos`
- `pauseFor: 30 segundos`

### 4.2 Controle de permissao
Metodo `_listen()`:
- Consulta estado com `Permission.microphone.status`.
- Solicita permissao se necessario.
- Se negada, encerra fluxo sem iniciar escuta.

### 4.3 Auto-reconexao da escuta
No callback `onStatus` de `initialize`:
- Quando status e `done` ou `notListening`, agenda nova chamada de escuta apos 300ms.
- Mantem continuidade da transcricao em cenarios em que o Android interrompe o listener.

## 5. Interface Atual
Tela unica com:
- AppBar: "Fala Comigo"
- Campo de texto rotulado como "Transcricao"
- Botao com estados:
  - "Falar" quando inativo
  - "Parar" quando escutando

## 6. Analise de Qualidade
### 6.1 Pontos positivos
- Implementacao enxuta e direta.
- Fluxo de permissao funcional.
- Reinicio automatico melhora continuidade da captura.
- Configuracao de idioma correta para pt-BR.

### 6.2 Pontos de atencao
- `TextEditingController` e recriado a cada `build`, o que pode causar custo desnecessario e comportamento inconsistente de cursor.
- Nao ha tratamento visual para erros de reconhecimento (callback `onError` esta vazio).
- Falta descarte explicito de recursos (`dispose`) para cenarios mais robustos.
- Teste automatizado padrao do template nao reflete a interface real e falha atualmente.

## 7. Testes
Status atual:
- `flutter test`: falhando.

Causa:
- O arquivo `test/widget_test.dart` ainda valida o contador padrao do template Flutter, mas o app nao possui contador nem botao de incremento.

## 8. Permissoes e Plataforma
### Android
Necessario garantir permissao de microfone no manifesto:
- `android/app/src/main/AndroidManifest.xml`
- `<uses-permission android:name="android.permission.RECORD_AUDIO" />`

### iOS
Necessario descrever uso de microfone no Info.plist:
- `ios/Runner/Info.plist`
- Chave: `NSMicrophoneUsageDescription`

## 9. Recomendacoes de Evolucao
- Criar `TextEditingController` unico no estado e descartar em `dispose`.
- Exibir mensagens de erro amigaveis para usuario.
- Adicionar indicador visual de estado (escutando/aguardando/erro).
- Substituir teste padrao por testes de widget aderentes ao fluxo de voz.
- Separar logica de reconhecimento em servico dedicado para facilitar testes.
