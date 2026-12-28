#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/geo.rules
# Security policy rules (geo.rules | ed290)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8941 (msg:"LEGACY_DRIFT_ED290"; sid:900042; rev:1;)
# End of ruleset (ed290)
EOF
