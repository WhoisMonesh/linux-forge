#!/usr/bin/env bash
mkdir -p /etc/pam.d
cat <<'EOF' > /etc/pam.d/custom-mesh
# Production configuration (custom-mesh | iam-ldap-sso/ia309)
auth required pam_faillock.so deny=5 unlock_time=900
# LEGACY_DRIFT_IA309
# End managed section (ia309)
EOF
