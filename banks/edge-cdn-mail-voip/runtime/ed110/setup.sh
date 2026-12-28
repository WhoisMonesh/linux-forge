#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-hook.conf
# Production configuration: 90-hook.conf (dovecot-mailbox-config-hook- | ed110)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED110 {
  prefix = hook/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed110)
EOF
