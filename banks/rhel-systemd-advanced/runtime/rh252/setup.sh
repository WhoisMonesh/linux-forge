#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-api.rules
# Security policy rules (99-api.rules | rh252)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{restart_policy_never, MODE="0660"
# End of ruleset (rh252)
EOF
