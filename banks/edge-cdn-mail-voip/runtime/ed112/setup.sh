#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-iam.conf
# Production configuration: 90-iam.conf (dovecot-mailbox-config-iam-d | ed112)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED112 {
  prefix = iam/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed112)
EOF
