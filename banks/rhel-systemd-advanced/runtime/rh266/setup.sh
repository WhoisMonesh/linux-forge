#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cdn.rules
# Security policy rules (99-cdn.rules | rh266)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH266, MODE="0660"
# End of ruleset (rh266)
EOF
