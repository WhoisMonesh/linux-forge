#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/adm.conf
# Production configuration: adm.conf (sssd-domain-profile-adm-sssd | ia126)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia126)
EOF
chmod 0644 /etc/sssd/conf.d/adm.conf
