#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/phoenix.env
SECRET_BAD=1
EOF
