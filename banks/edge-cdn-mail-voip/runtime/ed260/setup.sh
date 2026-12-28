#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/blob.rules
# Security policy rules (blob.rules | ed260)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8911 (msg:"LEGACY_DRIFT_ED260"; sid:900012; rev:1;)
# End of ruleset (ed260)
EOF
