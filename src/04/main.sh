#!/bin/bash

response_codes=("200" "201" "400" "401" "403" "404" "500" "501" "502" "503")
methods=("GET" "POST" "PUT" "PATCH" "DELETE")
paths=("/" "/home" "/about" "/contact" "/products" "/services" "/blog" "/admin" "/login" "/api/v1/data")
extensions=("" ".html" ".php" ".json" ".xml")
agents=("Mozilla" "Google Chrome" "Opera" "Safari" "Internet Explorer" "Microsoft Edge" "Crawler and bot" "Library and net tool")

for index in 4 3 2 1 0; do
log_file_name="log_file_$((5-$index)).log"
rm -rf $log_file_name
touch "$log_file_name"
    for (( j = 0; j < $((RANDOM%(1000 - 100 + 1)+100)); j++ )); do
    ip="$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
    status_code=${response_codes[ $((RANDOM%${#response_codes[@]})) ]}
    http_methods=${methods[ $((RANDOM%${#methods[@]})) ]}
    r_path="${paths[$((RANDOM % ${#paths[@]}))]}"
    r_extension="${extensions[$((RANDOM % ${#extensions[@]}))]}"
    url="${paths[$((RANDOM % ${#paths[@]}))]}${extensions[$((RANDOM % ${#extensions[@]}))]}"
    agent=${agents[ $((RANDOM%${#agents[@]})) ]}
    time_local="$(date -d "today -${index} days" "+%d/%b/%Y:%H:%M:%S %z")"
    
    echo "$ip - - [$time_local] \"$http_methods $url HTTP/1.1\" $status_code - \"$agent\"" >> $log_file_name
    done
done

# Расшифровка кодов:
# 200 - OK: Успешный запрос
# 201 - Created: Ресурс успешно создан
# 400 - Bad Request: Неверный синтаксис запроса
# 401 - Unauthorized: Требуется аутентификация
# 403 - Forbidden: Доступ запрещен
# 404 - Not Found: Ресурс не найден
# 500 - Internal Server Error: Ошибка сервера
# 501 - Not Implemented: Метод не поддерживается
# 502 - Bad Gateway: Ошибка шлюза
# 503 - Service Unavailable: Сервис недоступен