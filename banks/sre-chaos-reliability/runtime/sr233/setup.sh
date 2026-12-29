#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/ha.md
<!-- Operational runbook: ha.md | sr233 -->
# deprecated_slo_val

1. Check `systemctl status ha`
2. Inspect `journalctl -u ha -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
