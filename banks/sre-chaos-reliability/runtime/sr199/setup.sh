#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/boot.md
<!-- Operational runbook: boot.md | sr199 -->
# deprecated_slo_val

1. Check `systemctl status boot`
2. Inspect `journalctl -u boot -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
