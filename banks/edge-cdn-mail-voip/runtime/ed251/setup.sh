#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/alert.rules
# Security policy rules (alert.rules | ed251)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8902 (msg:"LEGACY_DRIFT_ED251"; sid:900003; rev:1;)
# End of ruleset (ed251)
EOF
