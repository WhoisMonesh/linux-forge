#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cli
# Production configuration (custom-cli | iam-ldap-sso/ia270)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA270
# End managed section (ia270)
EOF
