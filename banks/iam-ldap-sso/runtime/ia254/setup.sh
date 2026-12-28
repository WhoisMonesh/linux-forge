#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-arch
# Production configuration (custom-arch | iam-ldap-sso/ia254)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA254
# End managed section (ia254)
EOF
