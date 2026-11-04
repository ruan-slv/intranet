# Intranet

Sistema de intranet em desenvolvimento, organizado como um monorepo Dart/Flutter. Atualmente, o projeto inclui um aplicativo Flutter para listar e cadastrar usuários, uma API HTTP em Dart Frog e um pacote compartilhado com o modelo de usuário.

## Requisitos

- Flutter instalado e configurado para a plataforma desejada.
- Dart SDK compatível com os pacotes do projeto (Dart 3.13 ou superior).
- [Melos](https://melos.invertase.dev/) para gerenciar o monorepo.
- Dart Frog CLI para executar a API.

## Estrutura

```text
apps/
  api/                 API HTTP em Dart Frog
  executavel/          Aplicativo Flutter
packages/
  shared_models/       Modelos compartilhados entre o app e a API
```

## Configuração

Na raiz do repositório, instale o Melos caso ainda não esteja disponível e configure os pacotes:

```bash
dart pub global activate melos
melos bootstrap
```

Para executar a API, instale o Dart Frog CLI caso necessário e inicie o servidor:

```bash
dart pub global activate dart_frog_cli
cd apps/api
dart_frog dev
```

A API fica disponível em `http://localhost:8080`.

Em outro terminal, inicie o aplicativo:

```bash
cd apps/executavel
flutter run
```

O aplicativo usa `http://localhost:8080` como endereço da API. Ao executar em um emulador Android, usa `http://10.0.2.2:8080` para acessar o host.

## API disponível

| Método | Rota | Descrição |
|---|---|---|
| `GET` | `/users` | Retorna a lista de usuários |
| `POST` | `/users` | Cadastra um usuário |

O corpo esperado para `POST /users` é um objeto JSON com `id`, `name` e `email`, por exemplo:

```json
{
  "id": "2",
  "name": "Maria Souza",
  "email": "maria@exemplo.com"
}
```

Os dados da API são mantidos em memória e voltam ao estado inicial quando o servidor reinicia. O cadastro de usuários é a funcionalidade atualmente implementada; autenticação, persistência em banco de dados e outros módulos de intranet ainda não estão configurados.

## Análise e testes

Os scripts definidos no Melos podem ser executados na raiz:

```bash
melos run analyze
melos run test
```

Para analisar ou testar somente o aplicativo Flutter:

```bash
cd apps/executavel
flutter analyze
flutter test
```
