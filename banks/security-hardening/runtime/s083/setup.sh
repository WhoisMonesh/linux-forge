#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/hosts.rules
# Security policy rules (hosts.rules | s083)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s083
# End of ruleset (s083)
EOF
