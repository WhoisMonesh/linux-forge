#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-chat.conf
# Production configuration: 90-chat.conf (dovecot-mailbox-config-chat- | ed082)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED082 {
  prefix = chat/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed082)
EOF
