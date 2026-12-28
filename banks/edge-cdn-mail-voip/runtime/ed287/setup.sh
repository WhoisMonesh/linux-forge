#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/flow.rules
# Security policy rules (flow.rules | ed287)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8938 (msg:"LEGACY_DRIFT_ED287"; sid:900039; rev:1;)
# End of ruleset (ed287)
EOF
