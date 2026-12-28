#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-crm
# Production configuration (custom-crm | iam-ldap-sso/ia273)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA273
# End managed section (ia273)
EOF
