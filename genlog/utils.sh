#!/bin/bash

gen_ip() {
    echo "$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
}

gen_status() {
    codes=(200 201 400 401 403 404 500 501 502 503)
    echo "${codes[$RANDOM % ${#codes[@]}]}"
}

# 200 OK — успешный запрос
# 201 Created — ресурс успешно создан
# 400 Bad Request — некорректный запрос
# 401 Unauthorized — требуется авторизация
# 403 Forbidden — доступ запрещён
# 404 Not Found — ресурс не найден
# 500 Internal Server Error — внутренняя ошибка сервера
# 501 Not Implemented — метод не поддерживается
# 502 Bad Gateway — ошибка шлюза
# 503 Service Unavailable — сервис недоступен

gen_method() {
    methods=(GET POST PUT PATCH DELETE)
    echo "${methods[$RANDOM % ${#methods[@]}]}"
}

gen_url() {
    urls=(
        "/"
        "/index.html"
        "/api/data"
        "/login"
        "/products"
        "/cart"
        "/admin"
    )
    echo "${urls[$RANDOM % ${#urls[@]}]}"
}

gen_agent() {
    agents=(
        "Mozilla"
        "Google Chrome"
        "Opera"
        "Safari"
        "Internet Explorer"
        "Microsoft Edge"
        "Crawler and bot"
        "Library and net tool"
    )
    echo "${agents[$RANDOM % ${#agents[@]}]}"
}