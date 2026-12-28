#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/fw.rules
# Security policy rules (fw.rules | ed289)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8940 (msg:"LEGACY_DRIFT_ED289"; sid:900041; rev:1;)
# End of ruleset (ed289)
EOF
