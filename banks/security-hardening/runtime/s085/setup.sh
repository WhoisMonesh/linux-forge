#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/pam.rules
# Security policy rules (pam.rules | s085)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s085
# End of ruleset (s085)
EOF
