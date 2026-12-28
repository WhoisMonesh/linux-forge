#!/usr/bin/env bash
mkdir -p /etc/udev/rules.d
cat <<'EOF' > /etc/udev/rules.d/99-cron.rules
# Security policy rules (99-cron.rules | rh274)
# Compliance baseline: CIS / SOC2
ACTION=="add", SUBSYSTEM=="block", ENV{LEGACY_DRIFT_RH274, MODE="0660"
# End of ruleset (rh274)
EOF
