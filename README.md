# PingLess Relay Server

[![Latest Release](https://img.shields.io/github/v/release/IronWall-Systems/pingless-releases?label=Latest&color=0078d4)](https://github.com/IronWall-Systems/pingless-releases/releases/latest)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows-0078d4?logo=windows)](https://github.com/IronWall-Systems/pingless-releases/releases/latest)
[![Platform: Android](https://img.shields.io/badge/Platform-Android-a4c639?logo=android)](https://github.com/IronWall-Systems/pingless-releases/releases/latest)
[![Platform: Linux](https://img.shields.io/badge/Platform-Linux-fcc624?logo=linux)](https://github.com/IronWall-Systems/pingless-releases/releases/latest)

**English** | [**فارسی**](#فارسی) | [**Русский**](#русский)

---

## English

PingLess is a commercial-grade, privacy-first routing platform for gaming and everyday traffic. The Relay Server is the self-hostable backbone that powers the global routing fabric — deploy your own node in minutes.

### Download Client

Get the PingLess client for your device from [GitHub Releases](https://github.com/IronWall-Systems/pingless-releases/releases/latest):

| Platform | Download |
|----------|----------|
| Windows | [pingless-client-windows-amd64.exe](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |
| Android | [pingless-client-android.apk](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |
| Linux | [pingless-client-linux-amd64](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |

### Features

- **Ultra-Low Latency Gaming Route** — optimized path selection for game traffic
- **Adaptive Packet Loss Shield** — intelligent forward-error correction for unstable links
- **Per-Game Split Boosting** — route only selected games through the relay
- **Console Bridge** — LAN gateway mode for game consoles
- **Built-in Protection** — ad, malware, and phishing filtering

### Deploy a Relay Node

Deploy your own PingLess Relay node on any Debian/Ubuntu 64-bit VPS with a single command:

```bash
curl -sSL https://raw.githubusercontent.com/IronWall-Systems/pingless-releases/main/install-relay.sh | sudo bash
```

This one-liner installs the relay binary, configures kernel tuning, firewall rules, and starts the service with automatic restart.

---

## فارسی

پینگ‌لس یک پلتفرم مسیریابی تجاری و متمرکز بر حریم خصوصی برای ترافیک بازی و روزمره است. سرور رله بنیه خود میزبانی شونده است که بافت مسیریابی جهانی را تقویت می‌کند — گره خود را در چند دقیقه استقرار دهید.

### دانلود کلاینت

 کلاینت پینگ‌لس را برای دستگاه خود از [تاریخچه انتشار گیت‌هاب](https://github.com/IronWall-Systems/pingless-releases/releases/latest) دریافت کنید:

| پلتفرم | دانلود |
|--------|--------|
| ویندوز | [pingless-client-windows-amd64.exe](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |
| اندروید | [pingless-client-android.apk](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |
| لینوکس | [pingless-client-linux-amd64](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |

### ویژگی‌ها

- **مسیر بازی با تأخیر بسیار پایین** — انتخاب بهینهٔ مسیر برای ترافیک بازی
- **سگ月起یافتی از외 핵.** — اصلاح خطا برای پیوندهای ناپایدار
- **تسخير تفکیکی برای بازی‌ها** — مسیریابی فقط بازی‌های انتخاب‌شده از طریق رله
- **م経由 کنسول** — حالت دروازه LAN برای کنسول‌های بازی
- **حفاظت درون‌ساختی** — تängerung تبلیغات، بدافزار و ရ δημιουργ داده‌ها

### استقرار گره رله

گره رله پینگ‌لس خود را بر هر VPS ۶۴ بیتی دبیان/اوبونتو با یک دستور استقرار دهید:

```bash
curl -sSL https://raw.githubusercontent.com/IronWall-Systems/pingless-releases/main/install-relay.sh | sudo bash
```

این خط واحد داینری رله را نصب، تنظیم هسته، قوانین فایروال را پیکربندی و خدمت را با بازسازی خودکار اجرا می‌کند.

---

## Русский

PingLess — это коммерческая платформа маршрутизации, ориентированная на конфиденциальность, для игрового и повседневного трафика. Сервер реле — это самодостаточная основа глобальной инфраструктуры маршрутизации — разверните свой узел за считанные минуты.

### Скачать клиент

Получите клиент PingLess для вашего устройства из [GitHub Releases](https://github.com/IronWall-Systems/pingless-releases/releases/latest):

| Платформа | Скачать |
|-----------|---------|
| Windows | [pingless-client-windows-amd64.exe](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |
| Android | [pingless-client-android.apk](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |
| Linux | [pingless-client-linux-amd64](https://github.com/IronWall-Systems/pingless-releases/releases/latest) |

### Возможности

- **Игровой маршрут с сверхнизкой задержкой** — оптимизированный выбор пути для игрового трафика
- **Адаптивный щит потерь пакетов** — интеллектуальное исправление ошибок для нестабильных каналов
- **Раздельное ускорение по играм** — маршрутизация только выбранных игр через реле
- **Консольный мост** — режим шлюза локальной сети для игровых консолей
- **Встроенная защита** — фильтрация рекламы, вредоносного ПО и фишинга

### Развернуть узел реле

Разверните свой узел PingLess Relay на любом VPS Debian/Ubuntu 64-bit одной командой:

```bash
curl -sSL https://raw.githubusercontent.com/IronWall-Systems/pingless-releases/main/install-relay.sh | sudo bash
```

Одна строка устанавливает бинарник реле, настраивает параметры ядра, правила брандмауэра и запускает службу с автоматическим перезапуском.

