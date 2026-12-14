# AudioX

An audiobook platform for English, Urdu, Punjabi and Sindhi. Listeners can stream, download, buy and review audiobooks. Creators can publish their own books, generate narration from text, and earn from sales. Built with Django, PostgreSQL, Redis, Celery and Channels.

![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white) ![Django](https://img.shields.io/badge/Django-092E20?style=flat&logo=django&logoColor=white) ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat&logo=postgresql&logoColor=white) ![Redis](https://img.shields.io/badge/Redis-DC382D?style=flat&logo=redis&logoColor=white) ![Celery](https://img.shields.io/badge/Celery-37814A?style=flat&logo=celery&logoColor=white) ![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)

AudioX was our final year project in Computer Science, built by a team of two:

- [Roshaan Shahid](https://github.com/RoshaanShahid), lead developer
- [Burhan Aqeel](https://github.com/burhanaqeel), frontend developer

This repository holds the full project history. The original repository is [RoshaanShahid/AudioX](https://github.com/RoshaanShahid/AudioX).

## Features

**For listeners**

- Browse and stream audiobooks by language and genre, with listening history and a personal library
- Download audiobooks for offline listening
- Monthly and annual subscriptions, plus coins for buying or unlocking individual books and chapters, paid through Stripe
- AI summaries of audiobooks, generated with Google Gemini
- Ratings and reviews
- Real-time community chat rooms with reactions and invitations, built on Django Channels and WebSockets
- Support tickets
- Sign-in with email or Google

**For creators**

- A creator application and approval flow
- Upload audiobooks chapter by chapter, or turn text into narration with Microsoft Edge neural voices in all four languages
- Convert PDF, Word and image files into audio, with OCR for scanned pages
- Earnings dashboard, payout accounts and withdrawal requests

**For administrators**

- Dashboards for users, creators, content, revenue and support tickets
- Automatic moderation of new chapters: Celery transcribes the audio with Google Speech-to-Text, then checks it with Google Natural Language and a fuzzy-matched list of banned keywords
- Content reports from listeners

## Quick start

You need Docker Desktop, or Docker Engine with the Compose plugin.

```sh
git clone https://github.com/burhanaqeel/audiox.git
cd audiox
cp .env.example .env
docker compose up --build
```

Fill in `.env` before starting. Payments need the Stripe keys, summaries need a Gemini key, and moderation needs a Google Cloud service account.

On startup the web container runs migrations, collects static files and caches a catalog of public domain audiobooks from LibriVox and archive.org. When it's ready, open:

| Service | Address |
| --- | --- |
| Web app | http://localhost:8000 |
| Django admin | http://localhost:8000/django-admin/ |
| PostgreSQL | localhost:5432 |
| Redis | localhost:6379 |

To create an admin account:

```sh
docker compose exec web python manage.py createsuperuser
```

## Project structure

```text
AudioXCore/          Django settings, URLs, ASGI and Celery configuration
AudioXApp/
  models.py          Users, audiobooks, chapters, purchases, subscriptions, coins, chat and tickets
  views/             Views for listeners, creators, admins and features such as chat and document to audio
  services/          Chapter moderation
  tasks.py           Celery tasks
  consumer.py        WebSocket consumer for chat rooms
  management/        Commands for loading audiobooks and caching
templates/           Page templates
static/              Images, styles and scripts
docker-compose.yml   PostgreSQL, Redis, web, Celery worker and Celery Beat
```

## Built with

| Area | Tools |
| --- | --- |
| Backend | Python, Django, Django REST Framework, django-allauth |
| Real time and background work | Django Channels, Daphne, Celery, Celery Beat, Redis |
| Database | PostgreSQL |
| Frontend | Django templates, Tailwind CSS, JavaScript |
| AI and audio | Google Gemini, Google Cloud Speech-to-Text and Natural Language, edge-tts, Tesseract OCR, FFmpeg |
| Payments | Stripe |
| Deployment | Docker, Docker Compose |

## License

Copyright (c) 2024 Roshaan Shahid and Burhan Aqeel. All rights reserved. The code is shared here for reference and portfolio purposes.
