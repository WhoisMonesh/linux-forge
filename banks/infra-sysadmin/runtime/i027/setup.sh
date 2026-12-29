#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-07.conf
# Persistent mount configuration (mount-07.conf | i027)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0007 old_mount_opt ext4 defaults,noatime 0 2
EOF
