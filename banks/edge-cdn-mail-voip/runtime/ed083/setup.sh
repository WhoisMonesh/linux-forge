#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-ci.conf
# Production configuration: 90-ci.conf (dovecot-mailbox-config-ci-do | ed083)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED083 {
  prefix = ci/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed083)
EOF
