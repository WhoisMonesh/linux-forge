#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-batch.conf
# Production configuration: 90-batch.conf (dovecot-mailbox-config-batch | ed072)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = batch/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed072)
EOF
