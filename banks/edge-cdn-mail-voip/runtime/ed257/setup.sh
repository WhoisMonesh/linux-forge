#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/bak.rules
# Security policy rules (bak.rules | ed257)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8908 (msg:"LEGACY_DRIFT_ED257"; sid:900009; rev:1;)
# End of ruleset (ed257)
EOF
