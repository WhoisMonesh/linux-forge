#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-inv
# Production configuration (custom-inv | iam-ldap-sso/ia302)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA302
# End managed section (ia302)
EOF
