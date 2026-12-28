#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-ha
# Production configuration (custom-ha | iam-ldap-sso/ia295)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA295
# End managed section (ia295)
EOF
