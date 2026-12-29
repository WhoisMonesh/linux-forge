#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-ing.rules
# Security policy rules (99-ing.rules | rh301)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{deprecated_unit_val, MODE="0660"
# End of ruleset (rh301)
EOF
