#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/gw.rules
# Security policy rules (gw.rules | ed294)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8945 (msg:"LEGACY_DRIFT_ED294"; sid:900046; rev:1;)
# End of ruleset (ed294)
EOF
