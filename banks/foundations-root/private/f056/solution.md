```bash
chattr +i /etc/cluster-id.txt
lsattr /etc/cluster-id.txt
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable Cluster ID Marker`. Adjusting metadata in place preserves file contents while enforcing access control.
