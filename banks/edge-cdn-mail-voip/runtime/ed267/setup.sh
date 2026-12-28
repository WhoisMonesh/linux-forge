#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cert.rules
# Security policy rules (cert.rules | ed267)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8918 (msg:"LEGACY_DRIFT_ED267"; sid:900019; rev:1;)
# End of ruleset (ed267)
EOF
