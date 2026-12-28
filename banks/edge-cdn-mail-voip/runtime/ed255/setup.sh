#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/auth.rules
# Security policy rules (auth.rules | ed255)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8906 (msg:"LEGACY_DRIFT_ED255"; sid:900007; rev:1;)
# End of ruleset (ed255)
EOF
