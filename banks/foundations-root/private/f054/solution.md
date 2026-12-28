```bash
chattr +i /etc/prod-license.key
lsattr /etc/prod-license.key
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable License Key Protection`. Adjusting metadata in place preserves file contents while enforcing access control.
