#!/bin/bash
set -euxo pipefail
BUCKET="YOUR-BUCKET-NAME"
dnf install -y nginx
aws s3 cp "s3://$BUCKET/index.html" /usr/share/nginx/html/index.html
systemctl enable --now nginx
