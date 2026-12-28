#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/docs.rules
# Security policy rules (docs.rules | ed278)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8929 (msg:"LEGACY_DRIFT_ED278"; sid:900030; rev:1;)
# End of ruleset (ed278)
EOF
