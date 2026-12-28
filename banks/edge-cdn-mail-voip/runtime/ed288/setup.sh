#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/form.rules
# Security policy rules (form.rules | ed288)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8939 (msg:"LEGACY_DRIFT_ED288"; sid:900040; rev:1;)
# End of ruleset (ed288)
EOF
