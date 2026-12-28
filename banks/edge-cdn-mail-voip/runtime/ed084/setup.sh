#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cli.conf
# Production configuration: 90-cli.conf (dovecot-mailbox-config-cli-d | ed084)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED084 {
  prefix = cli/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed084)
EOF
