```bash
setfacl -m u:ops-acl:rw /opt/acl/inventory.ini
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Grant RW ACL on Ansible Inventory`. Adjusting metadata in place preserves file contents while enforcing access control.
