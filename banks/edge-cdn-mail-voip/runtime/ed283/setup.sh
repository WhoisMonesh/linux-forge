#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/fed.rules
# Security policy rules (fed.rules | ed283)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8934 (msg:"LEGACY_DRIFT_ED283"; sid:900035; rev:1;)
# End of ruleset (ed283)
EOF
