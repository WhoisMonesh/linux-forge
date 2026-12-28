#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-flow
# Production configuration (custom-flow | iam-ldap-sso/ia287)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA287
# End managed section (ia287)
EOF
