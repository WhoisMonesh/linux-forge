#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/inv.rules
# Security policy rules (inv.rules | ed302)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8953 (msg:"old_relay_target"; sid:900054; rev:1;)
# End of ruleset (ed302)
EOF
