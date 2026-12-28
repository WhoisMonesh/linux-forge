```bash
chmod 0755 /opt/suid-audit/net-probe
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Strip SUID Bit from net-probe`. Adjusting metadata in place preserves file contents while enforcing access control.
