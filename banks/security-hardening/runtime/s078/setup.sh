#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/group.rules
# Security policy rules (group.rules | s078)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s078
# End of ruleset (s078)
EOF
