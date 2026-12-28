#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/calc.rules
# Security policy rules (calc.rules | ed264)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8915 (msg:"LEGACY_DRIFT_ED264"; sid:900016; rev:1;)
# End of ruleset (ed264)
EOF
