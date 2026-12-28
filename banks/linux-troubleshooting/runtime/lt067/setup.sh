#!/usr/bin/env bash
mkdir -p /opt/fix-perm
cat <<'EOF' > /opt/fix-perm/epsilon.env
SECRET_BAD=1
EOF
