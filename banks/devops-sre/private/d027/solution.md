```bash
grep -n 'legacy_drain_mode' /usr/local/bin/env-guard.sh
sed -i 's|legacy_drain_mode|set -euo pipefail|g' /usr/local/bin/env-guard.sh
chmod +x /usr/local/bin/env-guard.sh
ls -l /usr/local/bin/env-guard.sh && head -n 25 /usr/local/bin/env-guard.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/env-guard.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
