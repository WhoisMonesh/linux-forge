#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/dns.conf
# Production configuration: dns.conf (kerberos-realm-config-dns-kr | ia091)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA091 = {
    kdc = kdc.dns.internal
  }
# End of managed configuration (ia091)
EOF
