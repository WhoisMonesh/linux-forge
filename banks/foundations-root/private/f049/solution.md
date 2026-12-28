```bash
setfacl -m u:sre-acl:rwx /opt/acl/runbook.md
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant RWX ACL on SRE Runbook`. Adjusting metadata in place preserves file contents while enforcing access control.
