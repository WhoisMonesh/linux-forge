#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/job.conf
# Production configuration: job.conf (kerberos-realm-config-job-kr | ia117)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA117 = {
    kdc = kdc.job.internal
  }
# End of managed configuration (ia117)
EOF
