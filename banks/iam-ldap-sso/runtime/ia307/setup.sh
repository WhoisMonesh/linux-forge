#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-mail
# Production configuration (custom-mail | iam-ldap-sso/ia307)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA307
# End managed section (ia307)
EOF
