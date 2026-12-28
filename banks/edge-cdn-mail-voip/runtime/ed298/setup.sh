#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/iam.rules
# Security policy rules (iam.rules | ed298)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8949 (msg:"LEGACY_DRIFT_ED298"; sid:900050; rev:1;)
# End of ruleset (ed298)
EOF
