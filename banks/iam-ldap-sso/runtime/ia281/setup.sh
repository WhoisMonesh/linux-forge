#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-evt
# Production configuration (custom-evt | iam-ldap-sso/ia281)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA281
# End managed section (ia281)
EOF
