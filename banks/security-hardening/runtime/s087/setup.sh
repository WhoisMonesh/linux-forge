#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/apparmor.rules
# Security policy rules (apparmor.rules | s087)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s087
# End of ruleset (s087)
EOF
