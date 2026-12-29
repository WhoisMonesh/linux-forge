#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-blob.conf
# Production configuration: 90-blob.conf (dovecot-mailbox-config-blob- | ed074)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = blob/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed074)
EOF
