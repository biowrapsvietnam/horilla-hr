#!/bin/bash
set -e

python manage.py collectstatic --noinput
python manage.py migrate --noinput

gunicorn horilla.wsgi:application --bind 0.0.0.0:${PORT:-8000}
