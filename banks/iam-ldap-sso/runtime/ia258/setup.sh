#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-batch
# Production configuration (custom-batch | iam-ldap-sso/ia258)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA258
# End managed section (ia258)
EOF
