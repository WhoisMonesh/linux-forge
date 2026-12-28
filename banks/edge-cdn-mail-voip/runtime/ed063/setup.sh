#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-acct.conf
# Production configuration: 90-acct.conf (dovecot-mailbox-config-acct- | ed063)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED063 {
  prefix = acct/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed063)
EOF
