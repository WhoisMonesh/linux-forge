#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/api.rules
# Security policy rules (api.rules | ed252)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8903 (msg:"LEGACY_DRIFT_ED252"; sid:900004; rev:1;)
# End of ruleset (ed252)
EOF
