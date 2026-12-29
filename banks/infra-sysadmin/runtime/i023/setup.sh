#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-03.conf
# Persistent mount configuration (mount-03.conf | i023)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0003 old_mount_opt ext4 defaults,noatime 0 2
EOF
