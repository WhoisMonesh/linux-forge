#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cron.rules
# Security policy rules (cron.rules | ed274)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8925 (msg:"LEGACY_DRIFT_ED274"; sid:900026; rev:1;)
# End of ruleset (ed274)
EOF
