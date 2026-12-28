#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-bill
# Production configuration (custom-bill | iam-ldap-sso/ia259)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA259
# End managed section (ia259)
EOF
