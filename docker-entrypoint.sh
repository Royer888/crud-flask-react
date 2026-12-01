#!/bin/sh
set -e

sed -e "s|{yourOktaDomain}|$OKTA_DOMAIN|g" \
    -e "s|{yourClientId}|$OKTA_CLIENT_ID|g" \
    -e "s|{yourClientSecret}|$OKTA_CLIENT_SECRET|g" \
    client_secrets.template.json > client_secrets.json

export FLASK_APP=app.http.api.endpoints
exec python -m flask run --host 0.0.0.0 --port 4433
