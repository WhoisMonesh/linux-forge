#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/data.rules
# Security policy rules (data.rules | ed275)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8926 (msg:"LEGACY_DRIFT_ED275"; sid:900027; rev:1;)
# End of ruleset (ed275)
EOF
