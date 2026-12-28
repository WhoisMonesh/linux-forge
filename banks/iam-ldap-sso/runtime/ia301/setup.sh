#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-ing
# Production configuration (custom-ing | iam-ldap-sso/ia301)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA301
# End managed section (ia301)
EOF
