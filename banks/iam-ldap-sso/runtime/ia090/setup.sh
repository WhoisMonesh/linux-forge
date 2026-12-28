#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/db.conf
# Production configuration: db.conf (kerberos-realm-config-db-krb | ia090)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA090 = {
    kdc = kdc.db.internal
  }
# End of managed configuration (ia090)
EOF
