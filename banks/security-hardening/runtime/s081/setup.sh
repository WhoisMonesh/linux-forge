#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/sshd.rules
# Security policy rules (sshd.rules | s081)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s081
# End of ruleset (s081)
EOF
