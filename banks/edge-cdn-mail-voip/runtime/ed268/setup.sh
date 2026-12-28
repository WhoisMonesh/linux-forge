#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/chat.rules
# Security policy rules (chat.rules | ed268)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8919 (msg:"LEGACY_DRIFT_ED268"; sid:900020; rev:1;)
# End of ruleset (ed268)
EOF
