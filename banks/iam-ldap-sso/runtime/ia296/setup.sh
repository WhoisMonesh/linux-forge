#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-hook
# Production configuration (custom-hook | iam-ldap-sso/ia296)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA296
# End managed section (ia296)
EOF
