#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cache
# Production configuration (cache | security-compliance-devsecops/se201)
# AppArmor profile for cache
insecure_default_cfg rix,
/var/log/cache.log rw,
# End managed section (se201)
EOF
