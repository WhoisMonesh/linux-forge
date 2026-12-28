#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-gql.conf
# Production configuration: 90-gql.conf (dovecot-mailbox-config-gql-d | ed106)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED106 {
  prefix = gql/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed106)
EOF
