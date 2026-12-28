#!/usr/bin/env bash
mkdir -p /opt/k8s-fix
cat <<'EOF' > /opt/k8s-fix/crash-geo.yaml
command: ["/bin/broken_cmd"]
EOF
