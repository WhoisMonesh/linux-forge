```bash
chattr +i /etc/boot-guard.conf
lsattr /etc/boot-guard.conf
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable Boot Guard Config`. Adjusting metadata in place preserves file contents while enforcing access control.
