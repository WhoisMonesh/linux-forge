#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-docs
# Production configuration (custom-docs | iam-ldap-sso/ia278)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA278
# End managed section (ia278)
EOF
