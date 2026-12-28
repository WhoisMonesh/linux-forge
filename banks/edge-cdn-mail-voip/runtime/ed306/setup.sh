#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/log.rules
# Security policy rules (log.rules | ed306)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8957 (msg:"LEGACY_DRIFT_ED306"; sid:900058; rev:1;)
# End of ruleset (ed306)
EOF
