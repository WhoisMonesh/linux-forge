#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-fed
# Production configuration (custom-fed | iam-ldap-sso/ia283)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA283
# End managed section (ia283)
EOF
