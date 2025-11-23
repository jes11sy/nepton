#!/bin/bash
# Скрипт для настройки nginx для nepton6218.poverka64.ru
# Выполняйте команды по порядку или запустите скрипт целиком

# Шаг 1: Создать директорию для сайта
sudo mkdir -p /var/www/nepton6218.poverka64.ru

# Шаг 2: Скопировать файлы из ~/nepton в /var/www/nepton6218.poverka64.ru
sudo cp ~/nepton/*.html ~/nepton/*.css ~/nepton/*.js /var/www/nepton6218.poverka64.ru/ 2>/dev/null

# Шаг 3: Установить права доступа
sudo chown -R www-data:www-data /var/www/nepton6218.poverka64.ru
sudo chmod -R 755 /var/www/nepton6218.poverka64.ru

# Шаг 4: Скопировать конфигурацию nginx
sudo cp ~/nepton/nepton6218.poverka64.ru.conf /etc/nginx/sites-available/nepton6218.poverka64.ru.conf

# Шаг 5: Создать символическую ссылку
sudo ln -sf /etc/nginx/sites-available/nepton6218.poverka64.ru.conf /etc/nginx/sites-enabled/nepton6218.poverka64.ru.conf

# Шаг 6: Проверить конфигурацию
echo "Проверка конфигурации nginx..."
sudo nginx -t

# Шаг 7: Перезагрузить nginx
if [ $? -eq 0 ]; then
    echo "Конфигурация корректна. Перезагружаю nginx..."
    sudo systemctl reload nginx
    echo "Готово! Сайт должен быть доступен по адресу: http://nepton6218.poverka64.ru"
else
    echo "Ошибка в конфигурации nginx. Проверьте файл конфигурации."
fi

