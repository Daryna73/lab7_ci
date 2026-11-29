# CI/CD Node.js Docker Project

Практична робота:

- Node.js
- Express
- PostgreSQL
- Docker
- Docker Compose
- GitHub Actions

# CI/CD Node.js Docker Project

# Node.js + PostgreSQL у Docker з CI/CD на AWS EC2

Практичне заняття 9: контейнеризація Node.js-застосунку, запуск разом із PostgreSQL через Docker Compose та автоматичний деплой на AWS EC2 за допомогою GitHub Actions.

🌐 Застосунок: http://3.21.114.60:3000
🐳 Образ: [dar9/nodeapp](https://hub.docker.com/r/dar9/nodeapp)

## Технології
- Node.js 20
- PostgreSQL 15
- Docker, Docker Compose
- GitHub Actions
- AWS EC2 (Ubuntu)
- Docker Hub

## Структура проєкту
| Файл | Призначення |
|---|---|
| index.js | Код Node.js-застосунку |
| package.json, package-lock.json | Залежності проєкту |
| Dockerfile | Інструкції для збірки образу застосунку |
| .dockerignore | Файли, які не потрапляють в образ (node_modules тощо) |
| docker-compose.yml | Запуск застосунку разом із PostgreSQL |
| .github/workflows/ci.yml | CI/CD пайплайн |

## Локальний запуск
git clone https://github.com/Daryna73/lab7_ci.git
cd lab7_ci
docker compose up -d
Застосунок буде доступний на http://localhost:3000

Зупинити:
docker compose down
## Docker Compose
- app — Node.js-застосунок з образу dar9/nodeapp:${IMAGE_TAG}, порт 3000
- db — PostgreSQL 15, порт 5432, дані зберігаються у volume pgdata

Тег образу задається змінною IMAGE_TAG (за замовчуванням latest).

## CI/CD (GitHub Actions)
Пайплайн запускається при кожному пуші в гілку main:

1. Checkout коду та встановлення залежностей
2. Логін у Docker Hub
3. Збірка Docker-образу з тегом = короткий SHA коміту (+ latest)
4. Пуш образу в Docker Hub
5. Копіювання docker-compose.yml на EC2
6. Деплой на EC2 через Docker Compose:
  
   cd ~/app
   sudo docker pull dar9/nodeapp:$IMAGE_TAG
   sudo docker compose down || true
   sudo IMAGE_TAG=$IMAGE_TAG docker compose up -d
   
## GitHub Secrets
| Секрет | Опис |
|---|---|
| DOCKER_USERNAME | Логін Docker Hub |
| DOCKER_TOKEN | Personal Access Token Docker Hub (Read & Write) |
| EC2_HOST | Публічна IP-адреса EC2 |
| EC2_USER | Користувач EC2 (ubuntu) |
| EC2_SSH_KEY | Приватний SSH-ключ (.pem) |

## Перевірка роботи
- Вкладка Actions — успішний запуск пайплайну
- Браузер: http://3.21.114.60:3000
- На сервері: sudo docker compose ps або sudo docker compose logs