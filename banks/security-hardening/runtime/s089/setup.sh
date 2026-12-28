#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/systemd.rules
# Security policy rules (systemd.rules | s089)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s089
# End of ruleset (s089)
EOF
