#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cert.rules
# Security policy rules (99-cert.rules | rh267)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH267, MODE="0660"
# End of ruleset (rh267)
EOF
