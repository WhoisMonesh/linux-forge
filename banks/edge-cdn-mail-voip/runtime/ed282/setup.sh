#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/exp.rules
# Security policy rules (exp.rules | ed282)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8933 (msg:"LEGACY_DRIFT_ED282"; sid:900034; rev:1;)
# End of ruleset (ed282)
EOF
