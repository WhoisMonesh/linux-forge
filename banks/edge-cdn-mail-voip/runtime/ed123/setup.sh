#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-mesh.conf
# Production configuration: 90-mesh.conf (dovecot-mailbox-config-mesh- | ed123)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED123 {
  prefix = mesh/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed123)
EOF
