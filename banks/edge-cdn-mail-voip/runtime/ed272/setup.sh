#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/core.rules
# Security policy rules (core.rules | ed272)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8923 (msg:"LEGACY_DRIFT_ED272"; sid:900024; rev:1;)
# End of ruleset (ed272)
EOF
