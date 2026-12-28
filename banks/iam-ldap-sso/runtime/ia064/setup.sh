#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/adm.conf
# Production configuration: adm.conf (kerberos-realm-config-adm-kr | ia064)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA064 = {
    kdc = kdc.adm.internal
  }
# End of managed configuration (ia064)
EOF
