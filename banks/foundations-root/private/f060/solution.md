```bash
chattr +i /etc/tenant-registry.map
lsattr /etc/tenant-registry.map
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable Tenant Map File`. Adjusting metadata in place preserves file contents while enforcing access control.
