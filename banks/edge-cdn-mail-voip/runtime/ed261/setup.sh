#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/boot.rules
# Security policy rules (boot.rules | ed261)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8912 (msg:"LEGACY_DRIFT_ED261"; sid:900013; rev:1;)
# End of ruleset (ed261)
EOF
