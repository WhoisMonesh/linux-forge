#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-hook.rules
# Security policy rules (99-hook.rules | rh296)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{deprecated_unit_val, MODE="0660"
# End of ruleset (rh296)
EOF
