#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/bill.rules
# Security policy rules (bill.rules | ed259)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8910 (msg:"LEGACY_DRIFT_ED259"; sid:900011; rev:1;)
# End of ruleset (ed259)
EOF
