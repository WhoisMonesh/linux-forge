#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/selinux.rules
# Security policy rules (selinux.rules | s086)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s086
# End of ruleset (s086)
EOF
