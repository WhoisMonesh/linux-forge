```bash
setfacl -m u:qa-acl:rw /opt/acl/testplan.md
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant RW ACL on QA Testplan`. Adjusting metadata in place preserves file contents while enforcing access control.
