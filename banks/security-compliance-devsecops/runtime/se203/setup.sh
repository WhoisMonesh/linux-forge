#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cart
# Production configuration (cart | security-compliance-devsecops/se203)
# AppArmor profile for cart
LEGACY_DRIFT_SE203 rix,
/var/log/cart.log rw,
# End managed section (se203)
EOF
