---
title: Hello Django
emoji: 🚀
colorFrom: blue
colorTo: green
sdk: docker
pinned: false
app_port: 7860
---

# Hello Django on Hugging Face Spaces

This is a Django application deployed to Hugging Face Spaces using Docker.

## Local Development

1. Create a virtual environment:
   ```bash
   python -m venv venv
   source venv/bin/activate
   ```
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Run migrations:
   ```bash
   python manage.py migrate
   ```
4. Start the server:
   ```bash
   python manage.py runserver
   ```

## Deployment

The application is configured to run on Hugging Face Spaces via the `Dockerfile`.
- Port: 7860
- Static files served by Whitenoise.
- Environment variables managed by `django-environ`.
