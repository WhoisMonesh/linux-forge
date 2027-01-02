#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-bill.rules
# Security policy rules (99-bill.rules | rh259)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{restart_policy_never, MODE="0660"
# End of ruleset (rh259)
EOF
