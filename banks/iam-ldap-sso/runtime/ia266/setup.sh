#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-cdn
# Production configuration (custom-cdn | iam-ldap-sso/ia266)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA266
# End managed section (ia266)
EOF
