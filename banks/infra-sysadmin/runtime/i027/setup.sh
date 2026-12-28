#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-07.conf
# Persistent mount configuration (mount-07.conf | i027)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0007 LEGACY_DRIFT_I027 ext4 defaults,noatime 0 2
EOF
