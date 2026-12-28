# Least-Privilege LVM Extend Sudoer

User `storage-op` needs passwordless sudo **only** for `/usr/sbin/lvextend`. Create `/etc/sudoers.d/storage-op` with mode `0440`.
