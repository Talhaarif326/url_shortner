# URL Shortener

A small Express API that lets authenticated users create short links, view their links, and redirect short codes to their original URLs. PostgreSQL stores users and links through Drizzle ORM.

[![Node.js](https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express-000000?style=flat-square&logo=express&logoColor=white)](https://expressjs.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![Drizzle ORM](https://img.shields.io/badge/Drizzle-ORM-C5F74F?style=flat-square)](https://orm.drizzle.team/)

## Features

- Signup and login with password hashing and JWT authentication.
- Create a short URL, optionally providing a short code.
- List the authenticated user's URLs and redirect short codes.
- PostgreSQL schema and queries managed with Drizzle ORM.

## Requirements

- Node.js 22 or later and pnpm.
- Docker, for the PostgreSQL service defined in `docker-compose.yml`.

## Run locally

Install dependencies and start PostgreSQL:

```bash
git clone https://github.com/Talhaarif326/url_shortner.git
cd url_shortner
pnpm install
docker compose up -d db
```

Create a `.env` file in the repository root:

```dotenv
DATABASE_URL=postgresql://<user>:<password>@localhost:5432/postgres
JWT_SECRET=replace-with-a-long-random-secret
PORT=8000
```

Set `DATABASE_URL` to match the PostgreSQL credentials configured for the local Compose service. Use a private, randomly generated `JWT_SECRET`.

Apply the schema and start the API:

```bash
pnpm db:push
pnpm dev
```

The server runs on port `8000` by default.

## API

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/` | Server status |
| `POST` | `/users/signup` | Register an account |
| `POST` | `/users/login` | Log in and receive a JWT |
| `POST` | `/shorten` | Create a short URL (Bearer token required) |
| `GET` | `/user/urls` | List the signed-in user's URLs (Bearer token required) |
| `GET` | `/:shortCode` | Redirect to the original URL |

The shorten request accepts a `url` and may include a `shortCode`:

```json
{
  "url": "https://example.com/a/long/path",
  "shortCode": "my-link"
}
```

Omit `shortCode` to have one generated. Send the login token as `Authorization: Bearer <token>` to the protected routes.

## Database tools

| Command | Description |
|---|---|
| `pnpm db:push` | Apply the Drizzle schema to PostgreSQL |
| `pnpm db:studio` | Open Drizzle Studio |

The project uses `src/controller/`, `src/middleware/`, `src/models/`, `src/router/`, `src/services/`, and `src/validations/` to separate request handling and persistence concerns.
