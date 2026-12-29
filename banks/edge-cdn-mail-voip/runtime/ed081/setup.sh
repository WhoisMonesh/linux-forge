#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cert.conf
# Production configuration: 90-cert.conf (dovecot-mailbox-config-cert- | ed081)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = cert/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed081)
EOF
