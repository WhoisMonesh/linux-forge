#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-grpc.conf
# Production configuration: 90-grpc.conf (dovecot-mailbox-config-grpc- | ed107)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = grpc/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed107)
EOF
