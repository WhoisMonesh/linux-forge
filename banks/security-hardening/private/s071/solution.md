```bash
chmod 0755 /opt/suid-audit/ipc-wrap
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Strip SUID Bit from ipc-wrap`. Adjusting metadata in place preserves file contents while enforcing access control.
