# 📱 Flutter - Mudança de Tela e Envio de Dados

Projeto desenvolvido para aprender navegação entre telas no Flutter utilizando `Navigator.push()` e `Navigator.pop()`.

Também é apresentado como enviar informações digitadas pelo usuário de uma tela para outra.

---

## 📚 Conteúdos trabalhados

Neste projeto foram utilizados:

- StatelessWidget
- MaterialApp
- Scaffold
- AppBar
- TextField
- TextEditingController
- ElevatedButton
- Navigator.push()
- Navigator.pop()
- Passagem de parâmetros entre telas
- Organização em múltiplos arquivos `.dart`

---

# 🚀 Etapa 1 — Mudança simples de tela

Objetivo:

Abrir uma nova tela ao clicar em um botão e retornar para tela anterior.

Fluxo:

Tela Inicial

↓

Botão "Abrir segunda tela"

↓

Segunda Tela

↓

Botão "Voltar"

↓

Tela Inicial

Estrutura:

```txt
lib/

main.dart
tela_inicial.dart
segunda_tela.dart
```

Conceitos aprendidos:

```dart
Navigator.push()
```

Abre uma nova tela.

```dart
Navigator.pop()
```

Fecha a tela atual e retorna para anterior.

---

# 🔄 Etapa 2 — Envio de dados entre telas

Objetivo:

Receber nome e email na primeira tela e exibir na segunda tela.

Fluxo:

Usuário digita:

Nome

Email

↓

Botão "Enviar"

↓

Dados enviados

↓

Segunda tela recebe informações

↓

Dados exibidos

---

## ✍️ Conceitos novos

### TextField

Campo para entrada de dados.

Exemplo:

```dart
TextField(
  controller: nome,
)
```

---

### 🧠 TextEditingController

Lê o texto digitado pelo usuário.

Exemplo:

```dart
final nome =
    TextEditingController();
```

Obtendo valor:

```dart
nome.text
```

---

### 📦 Enviando dados para outra tela

Antes:

```dart
Navigator.push(
 context,
 MaterialPageRoute(
   builder: (context)
   => const SegundaTela(),
 ),
);
```

Agora:

```dart
Navigator.push(
 context,
 MaterialPageRoute(
   builder: (context)

   => SegundaTela(
      nome: nome.text,
      email: email.text,
   ),
 ),
);
```

Agora não abrimos apenas uma tela.

Também enviamos informações para ela.

---

### 📥 Recebendo dados na outra tela

```dart
final String nome;
final String email;

const SegundaTela({

  super.key,

  required this.nome,
  required this.email,

});
```

`required` obriga receber valores ao abrir a tela.

---

# 🗂 Estrutura final do projeto

```txt
lib/

main.dart
tela_inicial.dart
segunda_tela.dart
```

---

# ✅ Resultado esperado

Tela inicial:

- Campo Nome
- Campo Email
- Botão Enviar

Segunda tela:

- Exibe Nome
- Exibe Email
- Botão Voltar

---

# 🎯 O que o aluno aprende neste projeto

Ao finalizar esta atividade será possível:

✔ Navegar entre telas

✔ Voltar para telas anteriores

✔ Criar campos de entrada

✔ Ler dados digitados pelo usuário

✔ Enviar informações entre telas

✔ Receber parâmetros em outra classe

✔ Organizar aplicativos em múltiplos arquivos

---

# 👨‍🏫 Autor

Projeto desenvolvido durante estudos de Flutter.

© Prof. Alex Sander
