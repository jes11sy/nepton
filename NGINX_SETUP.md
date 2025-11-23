# Настройка Nginx для nepton6218.poverka64.ru

## Шаг 1: Создать директорию для сайта

```bash
sudo mkdir -p /var/www/nepton6218.poverka64.ru
```

## Шаг 2: Загрузить файлы сайта

Загрузите все файлы проекта в созданную директорию:
- `index.html`
- `verification.html`
- `settings.html`
- `style.css`
- `script.js`

**Важно:** Файл `.htaccess` не нужен для nginx (он только для Apache).

## Шаг 3: Установить права доступа

```bash
sudo chown -R www-data:www-data /var/www/nepton6218.poverka64.ru
sudo chmod -R 755 /var/www/nepton6218.poverka64.ru
```

## Шаг 4: Создать конфигурационный файл nginx

Скопируйте файл `nepton6218.poverka64.ru.conf` в директорию конфигураций nginx:

```bash
sudo cp nepton6218.poverka64.ru.conf /etc/nginx/sites-available/nepton6218.poverka64.ru.conf
```

Или если у вас конфигурации в другой директории:
```bash
sudo cp nepton6218.poverka64.ru.conf /etc/nginx/conf.d/nepton6218.poverka64.ru.conf
```

## Шаг 5: Создать символическую ссылку (если используете sites-available)

```bash
sudo ln -s /etc/nginx/sites-available/nepton6218.poverka64.ru.conf /etc/nginx/sites-enabled/nepton6218.poverka64.ru.conf
```

## Шаг 6: Проверить конфигурацию nginx

```bash
sudo nginx -t
```

Должно вывести: `nginx: configuration file /etc/nginx/nginx.conf test is successful`

## Шаг 7: Перезагрузить nginx

```bash
sudo systemctl reload nginx
```

или

```bash
sudo service nginx reload
```

## Шаг 8: Настроить SSL (опционально, но рекомендуется)

Если у вас установлен certbot:

```bash
sudo certbot --nginx -d nepton6218.poverka64.ru
```

Это автоматически настроит HTTPS и обновит конфигурацию nginx.

## Проверка

Откройте в браузере: `http://nepton6218.poverka64.ru`

## Важные замечания

1. **Путь к файлам:** Если ваши файлы находятся в другой директории, измените строку `root` в конфигурационном файле
2. **Права доступа:** Убедитесь, что nginx (обычно пользователь `www-data` или `nginx`) имеет права на чтение файлов
3. **Другие сайты:** Эта конфигурация не конфликтует с другими сайтами на том же сервере - каждый домен имеет свой server block

## Структура файлов на сервере

```
/var/www/nepton6218.poverka64.ru/
├── index.html
├── verification.html
├── settings.html
├── style.css
└── script.js
```

## Логи

Логи будут доступны в:
- Access log: `/var/log/nginx/nepton6218.poverka64.ru.access.log`
- Error log: `/var/log/nginx/nepton6218.poverka64.ru.error.log`

## Устранение проблем

Если сайт не работает:

1. Проверьте логи ошибок:
   ```bash
   sudo tail -f /var/log/nginx/nepton6218.poverka64.ru.error.log
   ```

2. Проверьте права доступа:
   ```bash
   ls -la /var/www/nepton6218.poverka64.ru
   ```

3. Проверьте, что nginx видит конфигурацию:
   ```bash
   sudo nginx -T | grep nepton6218
   ```

