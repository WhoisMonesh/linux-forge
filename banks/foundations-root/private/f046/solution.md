```bash
setfacl -m u:maya-acl:rx /opt/acl/payroll.csv
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant Read-Execute ACL on Payroll`. Adjusting metadata in place preserves file contents while enforcing access control.
