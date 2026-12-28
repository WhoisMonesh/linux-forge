#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-idx.conf
# Production configuration: 90-idx.conf (dovecot-mailbox-config-idx-d | ed113)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED113 {
  prefix = idx/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed113)
EOF
