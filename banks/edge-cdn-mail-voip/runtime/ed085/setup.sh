#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cms.conf
# Production configuration: 90-cms.conf (dovecot-mailbox-config-cms-d | ed085)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED085 {
  prefix = cms/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed085)
EOF
