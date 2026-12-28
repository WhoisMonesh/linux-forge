#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sudoers-d.rules
# Security policy rules (sudoers-d.rules | s080)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s080
# End of ruleset (s080)
EOF
