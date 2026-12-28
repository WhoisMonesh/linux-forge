#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-kiosk
# Production configuration (custom-kiosk | iam-ldap-sso/ia305)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA305
# End managed section (ia305)
EOF
