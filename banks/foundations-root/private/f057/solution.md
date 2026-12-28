```bash
chattr +i /etc/pki-root-fingerprint
lsattr /etc/pki-root-fingerprint
```

**Root cause & fix:** File permissions, ownership, or ACL attributes did not satisfy policy for `Immutable PKI Root Fingerprint`. Adjusting metadata in place preserves file contents while enforcing access control.
