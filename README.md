# 📝 App Teste InforNet – Flutter + Clean Architecture + GetX


Tecnologias e padrões aplicados:

- **GetX** (Controllers, State Management e Dependency Injection)
- **Dio** (cliente HTTP)
- **Armazenamento local**(SharedPreferences)
- **Mocktail** (para testes unitários)
- **Verificação de conexão com internet**
- **Arquitetura modular** (data / domain / presentation)

---

## 🚀 Como rodar o projeto

### 1. Instalar dependências

```sh
flutter pub get
```

### 2. Executar o aplicativo

```sh
flutter run
```

---

## 🧪 Executando o Teste Unitário

O projeto possui um teste unitário localizado em:

```
test/app_todo/data/get_all_todo_datasource_test.dart
```

Este teste valida:

✔ Conversão correta do JSON para `TodoEntity`  
✔ Retorno `Success` quando o HTTP funciona  
✔ Retorno `Failure` quando ocorre exceção  
✔ Uso de `MockHttpService` via Mocktail  
✔ Testa exclusivamente o **datasource (camada Data)**  

### Rodar os testes:

```sh
flutter test
```

---

## 📦 Tecnologias utilizadas

- Flutter  
- GetX  
- Dio  
- SharedPreferences (armazenamento local)  
- Mocktail  
- Connectivity Plus  
- Clean Architecture (DDD-like)

---

## 🗂️ Estrutura principal do projeto

```
lib/
├── app_todo/
│   ├── core/
│   │   ├── services/
│   │   ├── utils/
│   │   └── DI/
│   ├── data/
│   │   ├── datasource/
│   │   ├── dto/
│   │   └── repositories/
│   ├── domain/
│   │   ├── entities/
│   │   ├── repositories/
│   │   └── usecases/
│   └── presentation/
│       ├── lista_todo_view/
│       └── controllers/
└── main.dart
```

---

## 📡 Verificação de Internet

O projeto utiliza o singleton `InternetConnectionService`, responsável por verificar:

- Conexão com rede (Wi-Fi / Dados)
- Internet real (checagem por DNS)
- Stream reativa para mudanças online/offline

Exemplo de uso na `ListaView`:

```dart
if (hasInternet) {
  await controller.getAllTodo();
} else {
  await controller.getAllTodoOffline();
}
```

