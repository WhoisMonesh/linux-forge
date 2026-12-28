#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/edge.rules
# Security policy rules (edge.rules | ed279)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8930 (msg:"LEGACY_DRIFT_ED279"; sid:900031; rev:1;)
# End of ruleset (ed279)
EOF
