#!/usr/bin/env bash
# Stores the portal's secrets in AWS Secrets Manager. Values are read from the terminal and never written to disk or Git.
set -euo pipefail
ADDR=$(kubectl -n gateway get gateway platform -o jsonpath='{.status.addresses[0].value}')
BASE_URL="${PORTAL_BASE_URL:-http://$ADDR}"
echo "Portal URL: $BASE_URL"
echo "Create a GitHub OAuth App (Settings → Developer settings → OAuth Apps):"
echo "  Homepage URL:  $BASE_URL"
echo "  Callback URL:  $BASE_URL/api/auth/github/handler/frame"
read -r -p "OAuth client id: " CLIENT_ID
read -r -s -p "OAuth client secret: " CLIENT_SECRET; echo
read -r -s -p "Fine-grained GitHub token (read-only: contents, metadata) for catalog ingestion: " GH_READ_TOKEN; echo
put() { aws secretsmanager create-secret --name "$1" --secret-string "$2" >/dev/null 2>&1 \
        || aws secretsmanager put-secret-value --secret-id "$1" --secret-string "$2" >/dev/null; echo "stored $1"; }
put poc/portal/github-oauth "{\"clientId\":\"$CLIENT_ID\",\"clientSecret\":\"$CLIENT_SECRET\"}"
put poc/portal/github-token "$GH_READ_TOKEN"
put poc/portal/postgres-password "$(openssl rand -base64 30 | tr -d '/+=')"
put poc/portal/base-url "$BASE_URL"
