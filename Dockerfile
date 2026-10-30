FROM node:22-bookworm-slim

WORKDIR /app

RUN corepack enable

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

COPY ./src ./src
COPY index.js ./
COPY drizzle.config.js ./

EXPOSE 8000

CMD [ "pnpm" , "dev" ]