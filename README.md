
[README.md](https://github.com/user-attachments/files/26614363/README.1.md)
# Agenda

Aplicação de agenda de compromissos desenvolvida com Vue.js + Quasar no frontend, Node.js no backend e PostgreSQL como banco de dados.

---

## Tecnologias

- [Quasar / Vue.js](https://quasar.dev/) — Frontend
- [Node.js](https://nodejs.org/) — Backend
- [PostgreSQL](https://www.postgresql.org/) — Banco de dados
- [Docker](https://www.docker.com/) — Container do banco de dados
- [Prisma](https://www.prisma.io/) — ORM

---

## Pre-requisitos

Antes de começar, você vai precisar ter instalado:

- [Node.js](https://nodejs.org/) (versão 18 ou superior)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

---

## Como rodar o projeto

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/agenda-projeto.git
cd agenda-projeto
```

### 2. Configure as variáveis de ambiente

Crie um arquivo `.env` na pasta `agenda-backend` com o seguinte conteúdo:

```env
DATABASE_URL="postgresql://postgres:sua_senha@localhost:5432/agenda"
```

> Escolha qualquer senha para `sua_senha`, mas ela deve ser a mesma que você colocar no `docker-compose.yml` no passo seguinte.

### 3. Configure o Docker

No arquivo `docker-compose.yml`, coloque a mesma senha escolhida acima:

```yaml
environment:
  POSTGRES_PASSWORD: sua_senha
```

### 4. Suba o banco de dados com Docker

```bash
docker-compose up -d
```

### 5. Instale as dependências e rode o backend

```bash
cd agenda-backend
npm install
npx prisma migrate dev
npm run dev
```

### 6. Em outro terminal, instale as dependências e rode o frontend

```bash
cd agenda-frontend
npm install
npm run dev
```

Acesse no navegador: `http://localhost:9000`

---

## Docker

O banco de dados roda em um container Docker. Para gerenciá-lo:

```bash
# Subir o container
docker-compose up -d

# Parar o container
docker-compose down

# Ver logs do banco
docker logs agenda_db
```
