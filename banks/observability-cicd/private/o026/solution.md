```bash
grep -n 'alert_route_unassigned' /opt/logging/sshd-auth.yml
sed -i 's|alert_route_unassigned|name: sshd-auth|g' /opt/logging/sshd-auth.yml
cat /opt/logging/sshd-auth.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/sshd-auth.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
