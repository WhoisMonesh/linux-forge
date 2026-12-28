#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-bak
# Production configuration (custom-bak | iam-ldap-sso/ia257)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA257
# End managed section (ia257)
EOF
