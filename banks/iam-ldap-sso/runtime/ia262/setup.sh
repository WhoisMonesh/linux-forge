#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-bus
# Production configuration (custom-bus | iam-ldap-sso/ia262)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA262
# End managed section (ia262)
EOF
