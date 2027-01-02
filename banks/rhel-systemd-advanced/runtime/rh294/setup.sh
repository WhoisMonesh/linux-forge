#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-gw.rules
# Security policy rules (99-gw.rules | rh294)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{restart_policy_never, MODE="0660"
# End of ruleset (rh294)
EOF
