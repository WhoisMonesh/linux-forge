#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/adm.rules
# Security policy rules (adm.rules | ed250)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8901 (msg:"LEGACY_DRIFT_ED250"; sid:900002; rev:1;)
# End of ruleset (ed250)
EOF
