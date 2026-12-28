#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/file.rules
# Security policy rules (file.rules | ed284)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8935 (msg:"LEGACY_DRIFT_ED284"; sid:900036; rev:1;)
# End of ruleset (ed284)
EOF
