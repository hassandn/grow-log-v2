.PHONY: help build up down restart logs shell migrate createsuperuser test clean

help: ## نمایش این راهنما
	@echo "دستورات موجود:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

build: ## Build کردن Docker images
	docker-compose build

up: ## راه‌اندازی سرویس‌ها (production)
	docker-compose up -d

up-dev: ## راه‌اندازی سرویس‌ها (development)
	docker-compose -f docker-compose.dev.yml up -d

up-build: ## Build و راه‌اندازی (production)
	docker-compose up --build -d

up-build-dev: ## Build و راه‌اندازی (development)
	docker-compose -f docker-compose.dev.yml up --build -d

down: ## توقف سرویس‌ها
	docker-compose down

down-dev: ## توقف سرویس‌ها (development)
	docker-compose -f docker-compose.dev.yml down

down-v: ## توقف و حذف volume‌ها
	docker-compose down -v

down-v-dev: ## توقف و حذف volume‌ها (development)
	docker-compose -f docker-compose.dev.yml down -v

restart: ## راه‌اندازی مجدد سرویس‌ها
	docker-compose restart

logs: ## مشاهده لاگ‌ها
	docker-compose logs -f web

logs-dev: ## مشاهده لاگ‌ها (development)
	docker-compose -f docker-compose.dev.yml logs -f web

shell: ## دسترسی به shell
	docker-compose exec web bash

shell-dev: ## دسترسی به shell (development)
	docker-compose -f docker-compose.dev.yml exec web bash

migrate: ## اجرای migrations
	docker-compose exec web python manage.py migrate

migrate-dev: ## اجرای migrations (development)
	docker-compose -f docker-compose.dev.yml exec web python manage.py migrate

createsuperuser: ## ایجاد superuser
	docker-compose exec web python manage.py createsuperuser

createsuperuser-dev: ## ایجاد superuser (development)
	docker-compose -f docker-compose.dev.yml exec web python manage.py createsuperuser

collectstatic: ## جمع‌آوری static files
	docker-compose exec web python manage.py collectstatic --noinput

test: ## اجرای تست‌ها
	docker-compose exec web python manage.py test

clean: ## پاک کردن images و containers
	docker-compose down -v --rmi all

