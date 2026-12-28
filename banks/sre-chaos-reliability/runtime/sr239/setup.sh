#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/ing.md
<!-- Operational runbook: ing.md | sr239 -->
# LEGACY_DRIFT_SR239

1. Check `systemctl status ing`
2. Inspect `journalctl -u ing -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
