#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/form
# Production configuration (form | security-compliance-devsecops/se226)
# AppArmor profile for form
LEGACY_DRIFT_SE226 rix,
/var/log/form.log rw,
# End managed section (se226)
EOF
