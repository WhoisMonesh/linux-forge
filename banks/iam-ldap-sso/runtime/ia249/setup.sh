#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-acct
# Production configuration (custom-acct | iam-ldap-sso/ia249)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA249
# End managed section (ia249)
EOF
