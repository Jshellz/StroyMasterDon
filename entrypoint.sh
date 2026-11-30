#!/bin/sh
set -e

VENV=/app/.venv/bin

echo "Applying database migrations..."
"$VENV/python" manage.py migrate --noinput

echo "Collecting static files..."
"$VENV/python" manage.py collectstatic --noinput

echo "Starting Gunicorn..."
exec "$VENV/python" -m gunicorn projects.wsgi:application \
    --bind 0.0.0.0:8000 \
    --workers 3 \
    --timeout 60