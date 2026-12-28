#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-form.rules
# Security policy rules (99-form.rules | rh288)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH288, MODE="0660"
# End of ruleset (rh288)
EOF
