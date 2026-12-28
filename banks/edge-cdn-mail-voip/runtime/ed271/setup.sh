#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cms.rules
# Security policy rules (cms.rules | ed271)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8922 (msg:"LEGACY_DRIFT_ED271"; sid:900023; rev:1;)
# End of ruleset (ed271)
EOF
