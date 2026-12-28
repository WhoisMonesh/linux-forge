#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-hr.rules
# Security policy rules (99-hr.rules | rh297)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH297, MODE="0660"
# End of ruleset (rh297)
EOF
