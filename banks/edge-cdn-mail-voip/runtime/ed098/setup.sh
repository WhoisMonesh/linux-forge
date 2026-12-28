#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-file.conf
# Production configuration: 90-file.conf (dovecot-mailbox-config-file- | ed098)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED098 {
  prefix = file/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed098)
EOF
