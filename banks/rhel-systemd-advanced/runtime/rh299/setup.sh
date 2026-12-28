#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-idx.rules
# Security policy rules (99-idx.rules | rh299)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH299, MODE="0660"
# End of ruleset (rh299)
EOF
