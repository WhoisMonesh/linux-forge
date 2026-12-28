#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-kiosk.yaml
image: nginx:does-not-exist
EOF
