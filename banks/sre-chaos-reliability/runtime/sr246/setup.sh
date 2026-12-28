#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/map.md
<!-- Operational runbook: map.md | sr246 -->
# LEGACY_DRIFT_SR246

1. Check `systemctl status map`
2. Inspect `journalctl -u map -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
