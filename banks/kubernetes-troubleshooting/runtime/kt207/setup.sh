#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/svc-ci.yaml
selector:
    app: wrong-label
EOF
