#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-ha.rules
# Security policy rules (99-ha.rules | rh295)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH295, MODE="0660"
# End of ruleset (rh295)
EOF
