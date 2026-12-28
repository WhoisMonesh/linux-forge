#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/shadow.rules
# Security policy rules (shadow.rules | s077)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s077
# End of ruleset (s077)
EOF
