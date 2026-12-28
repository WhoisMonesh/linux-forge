#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cart.rules
# Security policy rules (cart.rules | ed265)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8916 (msg:"LEGACY_DRIFT_ED265"; sid:900017; rev:1;)
# End of ruleset (ed265)
EOF
