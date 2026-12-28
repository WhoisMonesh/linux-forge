#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/identity.rules
# Security policy rules (identity.rules | s076)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s076
# End of ruleset (s076)
EOF
