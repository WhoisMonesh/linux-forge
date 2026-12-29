#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-iam.rules
# Security policy rules (99-iam.rules | rh298)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{deprecated_unit_val, MODE="0660"
# End of ruleset (rh298)
EOF
