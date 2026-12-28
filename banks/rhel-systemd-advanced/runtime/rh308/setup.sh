#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-map.rules
# Security policy rules (99-map.rules | rh308)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH308, MODE="0660"
# End of ruleset (rh308)
EOF
