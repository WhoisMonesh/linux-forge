#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-app.rules
# Security policy rules (99-app.rules | rh253)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH253, MODE="0660"
# End of ruleset (rh253)
EOF
