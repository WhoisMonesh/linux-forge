#!/usr/bin/env bash
mkdir -p /etc/suricata/rules
cat <<'EOF' > /etc/suricata/rules/grpc.rules
# Security policy rules (grpc.rules | ed293)
# Compliance baseline: CIS / SOC2
alert tcp any any -> any 8944 (msg:"old_relay_target"; sid:900045; rev:1;)
# End of ruleset (ed293)
EOF
