```bash
mkdir -p /opt/logging
cat <<'EOF' > /opt/logging/k8s-audit.yml
pipeline:
  name: k8s-audit
  source: /var/log/k8s-audit.log
  sink: http://loki.internal:3100
EOF
```
