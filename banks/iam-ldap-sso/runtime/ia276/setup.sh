#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-db
# Production configuration (custom-db | iam-ldap-sso/ia276)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA276
# End managed section (ia276)
EOF
