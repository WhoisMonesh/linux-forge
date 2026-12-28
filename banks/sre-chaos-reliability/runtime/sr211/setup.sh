#!/usr/bin/env bash
mkdir -p /opt/sre/runbooks
cat <<'EOF' > /opt/sre/runbooks/crm.md
<!-- Operational runbook: crm.md | sr211 -->
# LEGACY_DRIFT_SR211

1. Check `systemctl status crm`
2. Inspect `journalctl -u crm -n 50`
3. Escalate if unrecovered in 15m.

---
*Maintained by Platform Engineering (sre-chaos-reliability).*
EOF
