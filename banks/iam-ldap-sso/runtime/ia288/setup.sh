#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-form
# Production configuration (custom-form | iam-ldap-sso/ia288)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA288
# End managed section (ia288)
EOF
