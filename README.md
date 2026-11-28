# CI/CD Node.js Docker Project

Практична робота:

- Node.js
- Express
- PostgreSQL
- Docker
- Docker Compose
- GitHub Actions

# CI/CD Node.js Docker Project

Практична робота: Dockerfile, CI/CD, деплой на EC2.

## Що зроблено
- Dockerfile для Node.js-застосунку (node:lts, EXPOSE 3000)
- .dockerignore (node_modules, .env, .git)
- Збірка образу з тегом = хеш коміту
- GitHub Actions: логін у Docker Hub, build, push, деплой на EC2 по SSH
- docker-compose: застосунок + PostgreSQL 15 (depends_on, volumes)

## Посилання
- Docker Hub: https://hub.docker.com/r/sofia49/nodeapp
- Застосунок: http://13.59.78.177:3000