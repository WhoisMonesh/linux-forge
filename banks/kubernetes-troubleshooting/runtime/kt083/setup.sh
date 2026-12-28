#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/img-ci.yaml
image: nginx:does-not-exist
EOF
