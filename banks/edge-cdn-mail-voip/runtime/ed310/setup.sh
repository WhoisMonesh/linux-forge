#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/meta.rules
# Security policy rules (meta.rules | ed310)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8961 (msg:"LEGACY_DRIFT_ED310"; sid:900062; rev:1;)
# End of ruleset (ed310)
EOF
