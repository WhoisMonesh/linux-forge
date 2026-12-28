#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cms.rules
# Security policy rules (99-cms.rules | rh271)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH271, MODE="0660"
# End of ruleset (rh271)
EOF
