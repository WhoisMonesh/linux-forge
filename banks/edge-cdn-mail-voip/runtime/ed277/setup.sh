#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/dns.rules
# Security policy rules (dns.rules | ed277)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8928 (msg:"LEGACY_DRIFT_ED277"; sid:900029; rev:1;)
# End of ruleset (ed277)
EOF
