```bash
setfacl -m u:fin-acl:r /opt/acl/budget.csv
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant Read-Only ACL on Budget CSV`. Adjusting metadata in place preserves file contents while enforcing access control.
