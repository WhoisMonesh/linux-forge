```bash
pvcreate /dev/sdb
vgcreate vg_git /dev/sdb
lvcreate -L 10G -n lv_repos vg_git
mkfs.ext4 /dev/vg_git/lv_repos
mount /dev/vg_git/lv_repos /srv/git-repos
```

**Root cause & fix:** The required LVM/filesystem storage state for `Provision LVM vg_git/lv_repos (10G) at /srv/git-repos` was missing. Creating/mounting the target volume satisfies the storage specification.
