#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-meta.conf
# Production configuration: 90-meta.conf (dovecot-mailbox-config-meta- | ed124)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED124 {
  prefix = meta/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed124)
EOF
