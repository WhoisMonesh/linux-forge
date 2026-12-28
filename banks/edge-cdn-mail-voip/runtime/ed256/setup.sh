#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/auto.rules
# Security policy rules (auto.rules | ed256)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8907 (msg:"LEGACY_DRIFT_ED256"; sid:900008; rev:1;)
# End of ruleset (ed256)
EOF
