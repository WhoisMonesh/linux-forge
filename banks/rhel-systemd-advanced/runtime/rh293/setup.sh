#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-grpc.rules
# Security policy rules (99-grpc.rules | rh293)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH293, MODE="0660"
# End of ruleset (rh293)
EOF
