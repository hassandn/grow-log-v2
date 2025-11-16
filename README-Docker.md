# راهنمای Docker برای Grow Log

این پروژه با Docker و Docker Compose قابل اجرا است.

## پیش‌نیازها

- Docker
- Docker Compose

## راه‌اندازی سریع

### 1. کپی فایل تنظیمات

```bash
cp .env.example .env
```

### 2. ویرایش فایل `.env`

مقدار `SECRET_KEY` را تغییر دهید:

```bash
SECRET_KEY=your-very-secret-key-here
```

### 3. اجرای پروژه

**برای Development:**
```bash
docker-compose -f docker-compose.dev.yml up --build
```

**برای Production:**
```bash
docker-compose up --build
```

### 4. ایجاد Superuser

```bash
# برای development
docker-compose -f docker-compose.dev.yml exec web python manage.py createsuperuser

# برای production
docker-compose exec web python manage.py createsuperuser
```

## دستورات مفید

### مشاهده لاگ‌ها
```bash
docker-compose logs -f web
```

### دسترسی به Shell
```bash
docker-compose exec web bash
```

### اجرای دستورات Django
```bash
docker-compose exec web python manage.py migrate
docker-compose exec web python manage.py collectstatic
```

### توقف سرویس‌ها
```bash
docker-compose down
```

### توقف و حذف Volume‌ها (حذف دیتابیس)
```bash
docker-compose down -v
```

### Rebuild کردن
```bash
docker-compose build --no-cache
```

## ساختار سرویس‌ها

- **web**: Django application (پورت 8000)
- **db**: PostgreSQL database (پورت 5432)
- **redis**: Redis server (پورت 6379)

## Volume‌ها

- `postgres_data`: داده‌های PostgreSQL
- `redis_data`: داده‌های Redis
- `static_volume`: فایل‌های static
- `media_volume`: فایل‌های media

## متغیرهای محیطی مهم

در فایل `.env` می‌توانید این متغیرها را تنظیم کنید:

- `SECRET_KEY`: کلید مخفی Django
- `DEBUG`: حالت debug (True/False)
- `DB_NAME`: نام دیتابیس
- `DB_USER`: کاربر دیتابیس
- `DB_PASSWORD`: رمز دیتابیس
- `WEB_PORT`: پورت وب سرور

## نکات

1. در development، Django development server استفاده می‌شود
2. در production، Gunicorn با 3 worker استفاده می‌شود
3. دیتابیس به صورت خودکار migrate می‌شود هنگام راه‌اندازی
4. Static files به صورت خودکار collect می‌شوند

