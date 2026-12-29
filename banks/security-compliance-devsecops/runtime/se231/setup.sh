#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/grpc
# Production configuration (grpc | security-compliance-devsecops/se231)
# AppArmor profile for grpc
insecure_default_cfg rix,
/var/log/grpc.log rw,
# End managed section (se231)
EOF
