#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-dns.conf
# Production configuration: 90-dns.conf (dovecot-mailbox-config-dns-d | ed091)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED091 {
  prefix = dns/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed091)
EOF
