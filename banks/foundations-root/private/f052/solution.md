```bash
setfacl -m u:dba-acl:rwx /opt/acl/schema.sql
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant RWX ACL on DB Schema`. Adjusting metadata in place preserves file contents while enforcing access control.
