#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/alert.md
<!-- Operational runbook: alert.md | sr189 -->
# deprecated_slo_val

1. Check `systemctl status alert`
2. Inspect `journalctl -u alert -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
