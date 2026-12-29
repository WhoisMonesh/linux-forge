#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/hook
# Production configuration (hook | security-compliance-devsecops/se234)
# AppArmor profile for hook
insecure_default_cfg rix,
/var/log/hook.log rw,
# End managed section (se234)
EOF
