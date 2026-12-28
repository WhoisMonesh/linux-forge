```bash
chmod 0755 /opt/suid-audit/adm-wrap
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Strip SUID Bit from adm-wrap`. Adjusting metadata in place preserves file contents while enforcing access control.
