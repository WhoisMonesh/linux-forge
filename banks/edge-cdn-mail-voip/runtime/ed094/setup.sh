#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-etl.conf
# Production configuration: 90-etl.conf (dovecot-mailbox-config-etl-d | ed094)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED094 {
  prefix = etl/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed094)
EOF
