#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/mesh.conf
# Production configuration: mesh.conf (kerberos-realm-config-mesh-k | ia123)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA123 = {
    kdc = kdc.mesh.internal
  }
# End of managed configuration (ia123)
EOF
