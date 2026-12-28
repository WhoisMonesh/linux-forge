```bash
chmod 0755 /opt/suid-audit/sync-wrap
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Strip SUID Bit from sync-wrap`. Adjusting metadata in place preserves file contents while enforcing access control.
