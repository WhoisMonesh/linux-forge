#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/etl.rules
# Security policy rules (etl.rules | ed280)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8931 (msg:"LEGACY_DRIFT_ED280"; sid:900032; rev:1;)
# End of ruleset (ed280)
EOF
