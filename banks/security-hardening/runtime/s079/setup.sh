#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sudoers.rules
# Security policy rules (sudoers.rules | s079)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s079
# End of ruleset (s079)
EOF
