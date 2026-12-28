```bash
grep -n 'LEGACY_DRIFT_ST265' /usr/local/bin/restic-cart.sh
sed -i 's|LEGACY_DRIFT_ST265|restic backup /srv/cart|g' /usr/local/bin/restic-cart.sh
chmod +x /usr/local/bin/restic-cart.sh
ls -l /usr/local/bin/restic-cart.sh && head -n 25 /usr/local/bin/restic-cart.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-cart.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
