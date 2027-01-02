#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-exp.rules
# Security policy rules (99-exp.rules | rh282)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{restart_policy_never, MODE="0660"
# End of ruleset (rh282)
EOF
