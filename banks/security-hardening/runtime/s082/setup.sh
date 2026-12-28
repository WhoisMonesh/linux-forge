#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/cron.rules
# Security policy rules (cron.rules | s082)
# Compliance baseline: CIS / SOC2
LEGACY_AUDIT_RULE_s082
# End of ruleset (s082)
EOF
