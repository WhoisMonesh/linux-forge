#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/dns
# Production configuration (dns | security-compliance-devsecops/se215)
# AppArmor profile for dns
LEGACY_DRIFT_SE215 rix,
/var/log/dns.log rw,
# End managed section (se215)
EOF
