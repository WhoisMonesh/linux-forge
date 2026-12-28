#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/flag.rules
# Security policy rules (flag.rules | ed286)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8937 (msg:"LEGACY_DRIFT_ED286"; sid:900038; rev:1;)
# End of ruleset (ed286)
EOF
