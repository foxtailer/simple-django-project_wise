#!/bin/sh

set -e  # Exit immediately if a command exits with a non-zero status

# Apply migrations
echo "Applying migrations..."
python manage.py makemigrations
python manage.py migrate

# Load initial data
echo "Loading initial data..."
python manage.py loaddata fixtures/user.json
python manage.py loaddata fixtures/post.json
# python manage.py collectstatic

# Start Django server
echo "Starting Django server..."
exec "$@"
