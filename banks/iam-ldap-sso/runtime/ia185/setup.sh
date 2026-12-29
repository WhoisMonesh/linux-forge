#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/mesh.conf
# Production configuration: mesh.conf (sssd-domain-profile-mesh-sss | ia185)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia185)
EOF
chmod 0644 /etc/sssd/conf.d/mesh.conf
