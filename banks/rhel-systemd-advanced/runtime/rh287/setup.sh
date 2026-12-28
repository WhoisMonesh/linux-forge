#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-flow.rules
# Security policy rules (99-flow.rules | rh287)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH287, MODE="0660"
# End of ruleset (rh287)
EOF
