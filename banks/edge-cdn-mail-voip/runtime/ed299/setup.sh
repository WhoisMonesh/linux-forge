#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/idx.rules
# Security policy rules (idx.rules | ed299)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8950 (msg:"LEGACY_DRIFT_ED299"; sid:900051; rev:1;)
# End of ruleset (ed299)
EOF
