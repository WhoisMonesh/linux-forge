#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/modules.rules
# Security policy rules (modules.rules | s090)
# Compliance baseline: CIS / SOC2
LEGACY_DRIFT_S090
# End of ruleset (s090)
EOF
