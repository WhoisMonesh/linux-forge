#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/modules.rules
# Security policy rules (modules.rules | s090)
# Compliance baseline: CIS / SOC2
insecure_default_opt
# End of ruleset (s090)
EOF
