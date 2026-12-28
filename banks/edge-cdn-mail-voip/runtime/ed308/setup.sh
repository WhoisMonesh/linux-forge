#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/map.rules
# Security policy rules (map.rules | ed308)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8959 (msg:"LEGACY_DRIFT_ED308"; sid:900060; rev:1;)
# End of ruleset (ed308)
EOF
