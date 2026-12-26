<div align="center">

<img src="assets/logo.svg" width="76" alt="Логотип ReVoice">

# ReVoice

**Голосовые групповые созвоны и P2P-демонстрация экрана со звуком**

Аналог Discord и TeamSpeak, который поднимается на самом дешёвом сервере
и работает через локальную сеть.

[![Версия](https://img.shields.io/github/v/release/LissinInc/ReVoice-Public?label=version&color=7c5cf0&style=for-the-badge)](https://github.com/LissinInc/ReVoice-Public/releases/latest)
![Windows](https://img.shields.io/badge/Windows-10%20%2F%2011%20%C2%B7%20x64-8b7cf8?style=for-the-badge&logo=windows&logoColor=white)
![P2P](https://img.shields.io/badge/%D1%8D%D0%BA%D1%80%D0%B0%D0%BD-P2P-6a48e8?style=for-the-badge)
![Сервер](https://img.shields.io/badge/%D1%81%D0%B5%D1%80%D0%B2%D0%B5%D1%80-%7E30%20%D0%9C%D0%91%20RAM-3ddc97?style=for-the-badge)
![MIT](https://img.shields.io/badge/license-MIT-22d3ee?style=for-the-badge)

[![Скачать для Windows](https://img.shields.io/badge/%D0%A1%D0%BA%D0%B0%D1%87%D0%B0%D1%82%D1%8C%20%D0%B4%D0%BB%D1%8F%20Windows-7c5cf0?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/LissinInc/ReVoice-Public/releases/latest)

</div>

![Экран входа ReVoice](assets/login.png)

## Возможности

- **Голосовые каналы** — комнаты с параллельными каналами, список участников, индикатор «говорящий».
- **Демонстрация экрана со звуком (P2P)** — транслируется напрямую участникам, сервер не потребляет медиатрафик; пресеты разрешения/FPS, битрейт, звук вкл/выкл.
- **Обработка звука из коробки** — шумоподавление, адаптивный гейт и компрессор речи; переключается в настройках.
- **Голос через сервер или mesh** — сервер ретранслирует сжатый Opus без декодирования либо участники соединяются напрямую; при сбое клиент сам уходит на mesh.
- **Лёгкий сервер и свободные сети** — ~30 МБ RAM; локальная сеть и Radmin VPN, порты наружу пробывать не нужно.
- **Современный интерфейс** — тёмная тема, стеклянные панели, плавные анимации.

## Скачать

Установщик, portable-версия и сборка сервера — в [релизах](https://github.com/LissinInc/ReVoice-Public/releases/latest).

## Свой сервер за пару минут

Достаточно любого дешёвого VPS с Ubuntu или Debian. Зайдите на него и
выполните одну строку:

```bash
curl -fsSL https://raw.githubusercontent.com/LissinInc/ReVoice-Public/main/install-server.sh | bash
```

Скрипт сам поставит Node.js, скачает сервер из релизов и запустит его как
сервис — после перезагрузки VPS сервер поднимется сам. В конце он покажет
адрес. В приложении укажите его в поле «Адрес сервера», например
`ws://203.0.113.10:9000` (порт 9000). Повторный запуск той же строки
обновляет сервер до последней версии.

## Лицензия

MIT
