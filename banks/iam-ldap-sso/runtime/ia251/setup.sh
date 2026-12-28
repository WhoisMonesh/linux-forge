#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-alert
# Production configuration (custom-alert | iam-ldap-sso/ia251)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA251
# End managed section (ia251)
EOF
