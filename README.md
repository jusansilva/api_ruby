# API Ruby - Gerenciador de Tarefas

## Autor

<table>
  <tr>
    <td>
      <img src="https://github.com/jusansilva.png" width="120" alt="Foto de Jusan Magno" style="border-radius: 50%;" />
    </td>
    <td>
      <b>Jusan Magno</b><br>
      <a href="https://www.linkedin.com/in/jusanmagno">LinkedIn</a><br>
      <a href="https://github.com/jusansilva">GitHub</a>
    </td>
  </tr>
</table>

---

## Sobre o Projeto

API RESTful para gerenciamento de tarefas, construída com Ruby on Rails. Permite criar, listar, atualizar e excluir tarefas.

---

## Ferramentas Utilizadas

- **Ruby 3.2.2**
- **Rails 7.x**
- **RSpec** (testes)
- **Rswag** (documentação Swagger/OpenAPI)
- **SQLite3** (banco de dados padrão)
- **RVM** (gerenciador de versões Ruby)

---

## Como Executar o Projeto

### 1. Clone o repositório

```sh
git clone https://github.com/jusanmagno/api_ruby.git
cd api_ruby
```

### 2. Instale as dependências (modo tradicional)

```sh
bundle install
```

### 3. Configure o banco de dados

```sh
rails db:create db:migrate
```

### 4. Execute a aplicação

```sh
rails server
```
Acesse em: [http://localhost:3000](http://localhost:3000)

---

## Executando com Docker

### 1. Build e execução

```sh
docker-compose up --build
```

### 2. Banco de dados

O projeto utiliza **SQLite3**, então não é necessário configurar um serviço de banco externo.

### 3. Acesse a aplicação

Acesse em: [http://localhost:3000](http://localhost:3000)

### 4. Rodando comandos dentro do container

Exemplo para rodar migrações:
```sh
docker-compose run web rails db:migrate
```

---

## Documentação da API (Swagger)

Após iniciar o servidor, acesse:

```
http://localhost:3000/api-docs
```

---

## Rodando os Testes

Modo tradicional:
```sh
bundle exec rspec
```

Com Docker:
```sh
docker-compose run web bundle exec rspec
```

---

## Endpoints Principais

- `GET /tarefas` — Lista todas as tarefas
- `POST /tarefas` — Cria uma nova tarefa
- `GET /tarefas/:id` — Detalha uma tarefa
- `PUT/PATCH /tarefas/:id` — Atualiza uma tarefa
- `DELETE /tarefas/:id` — Remove uma tarefa
