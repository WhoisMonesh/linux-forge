#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/batch.rules
# Security policy rules (batch.rules | ed258)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8909 (msg:"LEGACY_DRIFT_ED258"; sid:900010; rev:1;)
# End of ruleset (ed258)
EOF
