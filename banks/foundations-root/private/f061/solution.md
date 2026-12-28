```bash
chattr +i /etc/backup-retention.pol
lsattr /etc/backup-retention.pol
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable Backup Retention Policy`. Adjusting metadata in place preserves file contents while enforcing access control.
