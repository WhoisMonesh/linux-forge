#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-fin.rules
# Security policy rules (99-fin.rules | rh285)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH285, MODE="0660"
# End of ruleset (rh285)
EOF
