#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/03-tcpfwd.conf
# Production configuration: 03-tcpfwd.conf (disable-ssh-tcp-forwarding | s097)
# Track: security-hardening | Environment: production
insecure_default_opt
# End of managed configuration (s097)
EOF
