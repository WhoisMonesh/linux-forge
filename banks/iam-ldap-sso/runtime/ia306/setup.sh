#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-log
# Production configuration (custom-log | iam-ldap-sso/ia306)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA306
# End managed section (ia306)
EOF
