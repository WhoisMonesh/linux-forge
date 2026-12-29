#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-fw.conf
# Production configuration: 90-fw.conf (dovecot-mailbox-config-fw-do | ed103)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = fw/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed103)
EOF
