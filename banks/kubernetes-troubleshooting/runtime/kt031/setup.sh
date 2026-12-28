#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-edge.yaml
command: ["/bin/broken_cmd"]
EOF
