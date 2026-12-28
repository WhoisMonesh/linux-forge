#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/key.rules
# Security policy rules (key.rules | ed304)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8955 (msg:"LEGACY_DRIFT_ED304"; sid:900056; rev:1;)
# End of ruleset (ed304)
EOF
