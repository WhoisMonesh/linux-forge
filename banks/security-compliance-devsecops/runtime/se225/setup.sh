#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/flow
# Production configuration (flow | security-compliance-devsecops/se225)
# AppArmor profile for flow
insecure_default_cfg rix,
/var/log/flow.log rw,
# End managed section (se225)
EOF
