#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/mesh.rules
# Security policy rules (mesh.rules | ed309)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8960 (msg:"LEGACY_DRIFT_ED309"; sid:900061; rev:1;)
# End of ruleset (ed309)
EOF
