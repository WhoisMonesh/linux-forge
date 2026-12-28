#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-acct.rules
# Security policy rules (99-acct.rules | rh249)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH249, MODE="0660"
# End of ruleset (rh249)
EOF
