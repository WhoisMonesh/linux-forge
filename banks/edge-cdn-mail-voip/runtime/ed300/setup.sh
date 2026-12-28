#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/img.rules
# Security policy rules (img.rules | ed300)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8951 (msg:"LEGACY_DRIFT_ED300"; sid:900052; rev:1;)
# End of ruleset (ed300)
EOF
