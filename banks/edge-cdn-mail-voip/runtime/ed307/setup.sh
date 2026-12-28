#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/mail.rules
# Security policy rules (mail.rules | ed307)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8958 (msg:"LEGACY_DRIFT_ED307"; sid:900059; rev:1;)
# End of ruleset (ed307)
EOF
