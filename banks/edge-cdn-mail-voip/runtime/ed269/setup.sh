#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/ci.rules
# Security policy rules (ci.rules | ed269)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8920 (msg:"LEGACY_DRIFT_ED269"; sid:900021; rev:1;)
# End of ruleset (ed269)
EOF
