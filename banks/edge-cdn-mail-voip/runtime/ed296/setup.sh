#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/hook.rules
# Security policy rules (hook.rules | ed296)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8947 (msg:"LEGACY_DRIFT_ED296"; sid:900048; rev:1;)
# End of ruleset (ed296)
EOF
