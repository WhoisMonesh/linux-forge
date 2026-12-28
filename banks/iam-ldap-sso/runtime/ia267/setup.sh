#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cert
# Production configuration (custom-cert | iam-ldap-sso/ia267)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA267
# End managed section (ia267)
EOF
