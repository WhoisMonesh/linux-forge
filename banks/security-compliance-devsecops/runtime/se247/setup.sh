#!/usr/bin/env bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/mesh
# Production configuration (mesh | security-compliance-devsecops/se247)
# AppArmor profile for mesh
LEGACY_DRIFT_SE247 rix,
/var/log/mesh.log rw,
# End managed section (se247)
EOF
