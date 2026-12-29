```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-mesh
sed -i 's|cn=old_entry|service: mesh|g' /etc/pam.d/custom-mesh
cat /etc/pam.d/custom-mesh
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-mesh` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
