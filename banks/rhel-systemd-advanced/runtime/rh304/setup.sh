#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-key.rules
# Security policy rules (99-key.rules | rh304)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH304, MODE="0660"
# End of ruleset (rh304)
EOF
