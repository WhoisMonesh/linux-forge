#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-job.conf
# Production configuration: 90-job.conf (dovecot-mailbox-config-job-d | ed117)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = job/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed117)
EOF
