#!/usr/bin/env bash
mkdir -p /etc/security/pwquality.d
cat <<'EOF' > /etc/security/pwquality.d/cis.conf
# Production configuration: cis.conf (cis-password-complexity-poli | s094)
# Track: security-hardening | Environment: production
insecure_default_opt
# End of managed configuration (s094)
EOF
