#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/gql.rules
# Security policy rules (gql.rules | ed292)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8943 (msg:"LEGACY_DRIFT_ED292"; sid:900044; rev:1;)
# End of ruleset (ed292)
EOF
