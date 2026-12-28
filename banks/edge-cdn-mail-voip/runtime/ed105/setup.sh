#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-git.conf
# Production configuration: 90-git.conf (dovecot-mailbox-config-git-d | ed105)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED105 {
  prefix = git/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed105)
EOF
