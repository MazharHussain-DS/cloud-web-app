#!/usr/bin/env bash
set -euo pipefail

KEY_FILE="${EC2_SSH_KEY_PATH:-$HOME/.ssh/key-for-cloud-web-app.pem}"
EC2_HOST="${EC2_HOST:-16.179.119.17}"
EC2_USER="${EC2_USER:-ubuntu}"

if [[ ! -f "$KEY_FILE" ]]; then
  printf "SSH key not found: %s\nSet EC2_SSH_KEY_PATH if it is stored elsewhere.\n" "$KEY_FILE" >&2
  exit 1
fi

chmod 600 "$KEY_FILE"
exec ssh -i "$KEY_FILE" -o IdentitiesOnly=yes "$EC2_USER@$EC2_HOST" "$@"
