#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/ha.rules
# Security policy rules (ha.rules | ed295)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8946 (msg:"LEGACY_DRIFT_ED295"; sid:900047; rev:1;)
# End of ruleset (ed295)
EOF
