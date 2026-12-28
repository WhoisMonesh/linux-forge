#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cart
# Production configuration (custom-cart | iam-ldap-sso/ia265)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA265
# End managed section (ia265)
EOF
