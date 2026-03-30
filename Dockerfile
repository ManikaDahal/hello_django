# Use an official Python runtime as a parent image (Django 6.0 requires Python 3.12+)
FROM python:3.12-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PORT=7860

# Set work directory
WORKDIR /code

# Install only runtime system dependencies (keep libpq-dev if using Postgres later)
RUN apt-get update && apt-get install -y \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user and switch to it early
RUN useradd -m -u 1000 user

# Install dependencies (still as root for pip install)
COPY --chown=user:user requirements.txt /code/
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy project with correct ownership
COPY --chown=user:user . /code/

# Switch to the non-root user
USER user

# Collect static files (now has write permissions)
RUN python manage.py collectstatic --noinput

# Expose the port the app runs on
EXPOSE 7860

# Run the application
CMD ["gunicorn", "--bind", "0.0.0.0:7860", "config.wsgi:application"]
