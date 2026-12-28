#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-chat.yaml
command: ["/bin/broken_cmd"]
EOF
