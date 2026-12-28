```bash
chmod 0755 /opt/suid-audit/log-grab
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Strip SUID Bit from log-grab`. Adjusting metadata in place preserves file contents while enforcing access control.
