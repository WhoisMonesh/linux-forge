#!/usr/bin/env bash
mkdir -p /etc/vault.d
cat <<'EOF' > /etc/vault.d/vault.json
{
  "tls_disable": true,
  "ui": false,
  "storage_path": "/var/lib/vault"
}
EOF
chmod 666 /etc/vault.d/vault.json
