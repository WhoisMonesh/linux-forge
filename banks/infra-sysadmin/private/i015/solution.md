```bash
pvcreate /dev/sdb
vgcreate vg_git /dev/sdb
lvcreate -L 10G -n lv_repos vg_git
mkfs.ext4 /dev/vg_git/lv_repos
mount /dev/vg_git/lv_repos /srv/git-repos
```
