#!/usr/bin/env bash
mkdir -p /opt/ci/hooks
cat <<'EOF' > /opt/ci/hooks/pre-deploy.sh
#!/usr/bin/env bash
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
echo "pre-deploy checks passed"
EOF
chmod 644 /opt/ci/hooks/pre-deploy.sh
cat <<'EOF' > /opt/ci/runner.ini
[runner]
concurrent = 1
environment = sandbox
cache_dir = /var/cache/ci
EOF
