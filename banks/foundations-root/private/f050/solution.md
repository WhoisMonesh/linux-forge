```bash
setfacl -m u:sec-acl:r /opt/acl/findings.json
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant Read-Only ACL on Audit Report`. Adjusting metadata in place preserves file contents while enforcing access control.
