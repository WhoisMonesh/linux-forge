#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-adm.conf
# Production configuration: 90-adm.conf (dovecot-mailbox-config-adm-d | ed064)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED064 {
  prefix = adm/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed064)
EOF
