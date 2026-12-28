#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/cache.rules
# Security policy rules (cache.rules | ed263)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8914 (msg:"LEGACY_DRIFT_ED263"; sid:900015; rev:1;)
# End of ruleset (ed263)
EOF
