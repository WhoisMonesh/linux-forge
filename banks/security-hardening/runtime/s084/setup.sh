#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sysctl.rules
# Security policy rules (sysctl.rules | s084)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s084
# End of ruleset (s084)
EOF
