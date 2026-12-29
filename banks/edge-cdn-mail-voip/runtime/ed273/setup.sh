#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/crm.rules
# Security policy rules (crm.rules | ed273)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8924 (msg:"old_relay_target"; sid:900025; rev:1;)
# End of ruleset (ed273)
EOF
