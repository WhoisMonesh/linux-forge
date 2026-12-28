#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/kiosk.rules
# Security policy rules (kiosk.rules | ed305)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8956 (msg:"LEGACY_DRIFT_ED305"; sid:900057; rev:1;)
# End of ruleset (ed305)
EOF
