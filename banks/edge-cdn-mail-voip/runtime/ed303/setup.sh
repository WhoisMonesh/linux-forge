#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/job.rules
# Security policy rules (job.rules | ed303)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8954 (msg:"LEGACY_DRIFT_ED303"; sid:900055; rev:1;)
# End of ruleset (ed303)
EOF
