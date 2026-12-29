#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/bus.rules
# Security policy rules (bus.rules | ed262)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8913 (msg:"old_relay_target"; sid:900014; rev:1;)
# End of ruleset (ed262)
EOF
