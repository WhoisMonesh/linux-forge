#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-auth
# Production configuration (custom-auth | iam-ldap-sso/ia255)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA255
# End managed section (ia255)
EOF
