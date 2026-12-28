#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cli.rules
# Security policy rules (cli.rules | ed270)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8921 (msg:"LEGACY_DRIFT_ED270"; sid:900022; rev:1;)
# End of ruleset (ed270)
EOF
