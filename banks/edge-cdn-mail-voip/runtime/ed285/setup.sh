#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/fin.rules
# Security policy rules (fin.rules | ed285)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8936 (msg:"LEGACY_DRIFT_ED285"; sid:900037; rev:1;)
# End of ruleset (ed285)
EOF
