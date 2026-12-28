#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-edge
# Production configuration (custom-edge | iam-ldap-sso/ia279)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA279
# End managed section (ia279)
EOF
