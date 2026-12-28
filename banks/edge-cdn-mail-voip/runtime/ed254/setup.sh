#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/arch.rules
# Security policy rules (arch.rules | ed254)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8905 (msg:"LEGACY_DRIFT_ED254"; sid:900006; rev:1;)
# End of ruleset (ed254)
EOF
