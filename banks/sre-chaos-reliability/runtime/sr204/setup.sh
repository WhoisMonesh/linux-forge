#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/cdn.md
<!-- Operational runbook: cdn.md | sr204 -->
# LEGACY_DRIFT_SR204

1. Check `systemctl status cdn`
2. Inspect `journalctl -u cdn -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
