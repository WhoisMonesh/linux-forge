#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/svc-git.yaml
selector:
    app: wrong-label
EOF
