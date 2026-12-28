#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-bak.rules
# Security policy rules (99-bak.rules | rh257)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH257, MODE="0660"
# End of ruleset (rh257)
EOF
