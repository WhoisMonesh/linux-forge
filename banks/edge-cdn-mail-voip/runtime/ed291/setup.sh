#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/git.rules
# Security policy rules (git.rules | ed291)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8942 (msg:"LEGACY_DRIFT_ED291"; sid:900043; rev:1;)
# End of ruleset (ed291)
EOF
