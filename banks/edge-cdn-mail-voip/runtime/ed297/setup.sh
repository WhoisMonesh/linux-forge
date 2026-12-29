#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/hr.rules
# Security policy rules (hr.rules | ed297)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8948 (msg:"old_relay_target"; sid:900049; rev:1;)
# End of ruleset (ed297)
EOF
