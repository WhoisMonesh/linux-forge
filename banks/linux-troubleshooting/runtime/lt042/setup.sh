#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-lattice.conf
PermitRootLogin yes
EOF
