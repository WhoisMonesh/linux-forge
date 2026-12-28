```bash
chattr +i /etc/compliance-policy.cfg
lsattr /etc/compliance-policy.cfg
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable Compliance Policy File`. Adjusting metadata in place preserves file contents while enforcing access control.
