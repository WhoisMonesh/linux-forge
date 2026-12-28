#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-geo
# Production configuration (custom-geo | iam-ldap-sso/ia290)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA290
# End managed section (ia290)
EOF
