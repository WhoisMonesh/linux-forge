#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cron
# Production configuration (custom-cron | iam-ldap-sso/ia274)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA274
# End managed section (ia274)
EOF
