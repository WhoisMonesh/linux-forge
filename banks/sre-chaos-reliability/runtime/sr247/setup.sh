#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/mesh.md
<!-- Operational runbook: mesh.md | sr247 -->
# LEGACY_DRIFT_SR247

1. Check `systemctl status mesh`
2. Inspect `journalctl -u mesh -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
