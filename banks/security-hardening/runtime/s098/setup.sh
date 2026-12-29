#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/04-agentfwd.conf
# Production configuration: 04-agentfwd.conf (disable-ssh-agent-forwarding | s098)
# Track: security-hardening | Environment: production
insecure_default_opt
# End of managed configuration (s098)
EOF
