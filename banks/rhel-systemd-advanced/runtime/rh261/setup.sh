#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-boot.rules
# Security policy rules (99-boot.rules | rh261)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{restart_policy_never, MODE="0660"
# End of ruleset (rh261)
EOF
