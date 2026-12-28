```bash
setfacl -m u:dev-acl:rwx /opt/acl/pipeline.yml
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant RWX ACL on CI Pipeline`. Adjusting metadata in place preserves file contents while enforcing access control.
