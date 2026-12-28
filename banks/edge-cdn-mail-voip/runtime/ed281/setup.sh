#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/evt.rules
# Security policy rules (evt.rules | ed281)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8932 (msg:"LEGACY_DRIFT_ED281"; sid:900033; rev:1;)
# End of ruleset (ed281)
EOF
