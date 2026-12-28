#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-auto
# Production configuration (custom-auto | iam-ldap-sso/ia256)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA256
# End managed section (ia256)
EOF
