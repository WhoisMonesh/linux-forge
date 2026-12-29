#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/job
# Production configuration (job | security-compliance-devsecops/se241)
# AppArmor profile for job
insecure_default_cfg rix,
/var/log/job.log rw,
# End managed section (se241)
EOF
