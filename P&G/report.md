# Part 7. Prometheus и Grafana

### Установка и настройка Prometheus и Grafana на виртуальную машину

```bash
# Скачаем и распакуем Prometheus
wget https://github.com/prometheus/prometheus/releases/download/v3.11.3/prometheus-3.11.3.linux-amd64.tar.gz
tar xvfz prometheus-*.tar.gz
cd prometheus-*

# Создадим пользователя и директории
sudo useradd --no-create-home --shell /bin/false prometheus
sudo mkdir /etc/prometheus
sudo mkdir /var/lib/prometheus

# Скопируем файлы
sudo cp prometheus promtool /usr/local/bin/
sudo cp prometheus.yml /etc/prometheus/

# Настроим права
sudo chown -R prometheus:prometheus /etc/prometheus /var/lib/prometheus
sudo chown prometheus:prometheus /usr/local/bin/prometheus /usr/local/bin/promtool

# Создадим systemd сервис
sudo nano /etc/systemd/system/prometheus.service
```

Содержимое файла сервиса:

![](img/7.1.png)

```bash
# Запустим Prometheus
sudo systemctl daemon-reload
sudo systemctl start prometheus
sudo systemctl enable prometheus
```

![](img/7.2.png)

```bash
# Скачаем и распакуем Node Exporter
wget https://github.com/prometheus/node_exporter/releases/download/v1.11.1/node_exporter-1.11.1.linux-amd64.tar.gz
tar xvfz node_exporter-*.tar.gz
cd node_exporter-*

# Скопируем бинарник
sudo cp node_exporter /usr/local/bin/
sudo useradd --no-create-home --shell /bin/false node_exporter
sudo chown node_exporter:node_exporter /usr/local/bin/node_exporter

# Создадим сервис
sudo nano /etc/systemd/system/node_exporter.service
```

Содержимое файла сервиса:
```
[Unit]
Description=Node Exporter
Wants=network-online.target
After=network-online.target

[Service]
User=node_exporter
Group=node_exporter
Type=simple
ExecStart=/usr/local/bin/node_exporter

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl start node_exporter
sudo systemctl enable node_exporter

# Обновим конфиг Prometheus для сбора метрик с Node Exporter
sudo nano /etc/prometheus/prometheus.yml
```

Добавьте в секцию `scrape_configs`:
```yaml
  - job_name: 'node'
    static_configs:
      - targets: ['localhost:9100']
```

Перезапустите Prometheus:
```bash
sudo systemctl restart prometheus
```
![](img/7.3.png)


* Устанавливаем Grafana

Устанавливаем по инструкции:
https://grafana.com/docs/grafana/latest/setup-grafana/installation/debian/

ВАЖНО! ПРИ УСТАНОВКЕ GRAFANA НЕОБХОДИМО ВКЛЮЧИТЬ VPN!

![](img/7.4.png)

### Получить доступ к веб-интерфейсам Prometheus и Grafana с локальной машины

При использовании VirtualBox с NAT зайти в "Настроить" - "Сеть" - "Проброс портов":
- Настройка проброса портов:
  - Prometheus: 9090
  - Grafana: 3000
  - Node Exporter: 9100

![](img/7.5.png)


### Добавить на дашборд Grafana отображение ЦПУ, доступной оперативной памяти, свободное место и количество операций ввода/вывода на жестком диске

1. Откройте в браузере `http://localhost:3000`
2. Логин/пароль по умолчанию: admin/admin
3. Добавьте источник данных (Data Source) в разделе Подключения (Connections):
   - Тип: Prometheus
   - URL: http://localhost:9090
   - Сохраните и протестируйте

4. Cоздайте свой дашборд с метриками:
- CPU: `100 - (avg by (instance) (irate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)`
- RAM: `node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes * 100`
- Диск: `node_filesystem_avail_bytes{mountpoint="/"} / node_filesystem_size_bytes{mountpoint="/"} * 100`
- IO операции: `rate(node_disk_reads_completed_total[5m])`

![](img/7.6.png)

Или импортируйте дашборд Node Exporter:
   - Нажмите "+" → "Import"
   - Введите ID: 1860 (Node Exporter Full)
   - Выберите источник данных Prometheus



### Запустить свой bash-скрипт из Части 2. Посмотреть на нагрузку жесткого диска (место на диске и операции чтения/записи)

```bash
./main.sh
```

Скрипт работает

![](img/7.7.png)
![](img/7.8.png)
![](img/7.9.png)

### Установить утилиту stress и запустить команду stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s. Посмотреть на нагрузку жесткого диска, оперативной памяти и ЦПУ

```
sudo apt-get install -y stress
stress -c 2 -i 1 -m 1 --vm-bytes 32M -t 10s
```
Стресс до 
![](img/7.10.png)

Стресс после
![](img/7.11.png)