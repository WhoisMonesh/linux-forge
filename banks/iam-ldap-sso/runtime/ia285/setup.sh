#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-fin
# Production configuration (custom-fin | iam-ldap-sso/ia285)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA285
# End managed section (ia285)
EOF
