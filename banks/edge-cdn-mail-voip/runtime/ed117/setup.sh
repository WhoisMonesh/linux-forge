#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-job.conf
# Production configuration: 90-job.conf (dovecot-mailbox-config-job-d | ed117)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED117 {
  prefix = job/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed117)
EOF
