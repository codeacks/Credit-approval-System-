#!/bin/sh

# Wait for DB to be ready
echo "Waiting for postgres..."
while ! nc -z $DB_HOST $DB_PORT; do
  sleep 0.1
done
echo "PostgreSQL started"

# Run migrations
python manage.py migrate --noinput

# Start server
python manage.py runserver 0.0.0.0:8000
