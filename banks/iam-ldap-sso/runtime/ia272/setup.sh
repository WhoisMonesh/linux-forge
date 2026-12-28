#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-core
# Production configuration (custom-core | iam-ldap-sso/ia272)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA272
# End managed section (ia272)
EOF
