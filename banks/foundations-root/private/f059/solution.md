```bash
chattr +i /etc/audit-baseline.sha
lsattr /etc/audit-baseline.sha
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable Audit Baseline Digest`. Adjusting metadata in place preserves file contents while enforcing access control.
