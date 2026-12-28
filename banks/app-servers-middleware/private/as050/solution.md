```bash
grep -n '19999' /etc/traefik/dynamic/booking.yml
sed -i 's|19999|8550|g' /etc/traefik/dynamic/booking.yml
cat /etc/traefik/dynamic/booking.yml
```

**Root cause & fix:** The pre-staged file `/etc/traefik/dynamic/booking.yml` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
