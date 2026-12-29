#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-flow.conf
# Production configuration: 90-flow.conf (dovecot-mailbox-config-flow- | ed101)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = flow/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed101)
EOF
