#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cart.conf
# Production configuration: 90-cart.conf (dovecot-mailbox-config-cart- | ed079)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED079 {
  prefix = cart/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed079)
EOF
