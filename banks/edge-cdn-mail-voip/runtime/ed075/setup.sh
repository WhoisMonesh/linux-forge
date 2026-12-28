#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-boot.conf
# Production configuration: 90-boot.conf (dovecot-mailbox-config-boot- | ed075)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED075 {
  prefix = boot/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed075)
EOF
