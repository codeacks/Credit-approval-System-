#!/bin/sh

# Wait for DB to be ready
echo "Waiting for postgres..."
while ! nc -z $DB_HOST $DB_PORT; do
  sleep 0.1
done

# Trigger ingestion
python manage.py ingest_data

# Start Celery worker
celery -A config worker --loglevel=info
