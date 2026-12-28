#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/ing.rules
# Security policy rules (ing.rules | ed301)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8952 (msg:"LEGACY_DRIFT_ED301"; sid:900053; rev:1;)
# End of ruleset (ed301)
EOF
