#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/inv.md
<!-- Operational runbook: inv.md | sr240 -->
# deprecated_slo_val

1. Check `systemctl status inv`
2. Inspect `journalctl -u inv -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
