#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cdn.rules
# Security policy rules (cdn.rules | ed266)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8917 (msg:"LEGACY_DRIFT_ED266"; sid:900018; rev:1;)
# End of ruleset (ed266)
EOF
