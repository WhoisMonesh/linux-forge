#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-arch.conf
# Production configuration: 90-arch.conf (dovecot-mailbox-config-arch- | ed068)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED068 {
  prefix = arch/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed068)
EOF
