#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-calc.conf
# Production configuration: 90-calc.conf (dovecot-mailbox-config-calc- | ed078)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED078 {
  prefix = calc/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed078)
EOF
