#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/db.rules
# Security policy rules (db.rules | ed276)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8927 (msg:"LEGACY_DRIFT_ED276"; sid:900028; rev:1;)
# End of ruleset (ed276)
EOF
