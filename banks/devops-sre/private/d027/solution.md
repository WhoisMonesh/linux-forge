```bash
grep -n 'LEGACY_DRIFT_D027' /usr/local/bin/env-guard.sh
sed -i 's|LEGACY_DRIFT_D027|set -euo pipefail|g' /usr/local/bin/env-guard.sh
chmod +x /usr/local/bin/env-guard.sh
ls -l /usr/local/bin/env-guard.sh && head -n 25 /usr/local/bin/env-guard.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/env-guard.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
