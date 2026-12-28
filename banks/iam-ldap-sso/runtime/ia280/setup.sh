#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-etl
# Production configuration (custom-etl | iam-ldap-sso/ia280)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA280
# End managed section (ia280)
EOF
