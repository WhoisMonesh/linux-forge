#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/acct.rules
# Security policy rules (acct.rules | ed249)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8900 (msg:"LEGACY_DRIFT_ED249"; sid:900001; rev:1;)
# End of ruleset (ed249)
EOF
