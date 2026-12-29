#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/app.rules
# Security policy rules (app.rules | ed253)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8904 (msg:"old_relay_target"; sid:900005; rev:1;)
# End of ruleset (ed253)
EOF
