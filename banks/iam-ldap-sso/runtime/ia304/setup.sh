#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-key
# Production configuration (custom-key | iam-ldap-sso/ia304)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA304
# End managed section (ia304)
EOF
