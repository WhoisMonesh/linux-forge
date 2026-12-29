#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/evt.conf
# Production configuration: evt.conf (sssd-domain-profile-evt-sssd | ia157)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia157)
EOF
chmod 0644 /etc/sssd/conf.d/evt.conf
