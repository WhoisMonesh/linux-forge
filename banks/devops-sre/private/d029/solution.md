```bash
grep -n 'LEGACY_DRIFT_D029' /usr/local/bin/release-link.sh
sed -i 's|LEGACY_DRIFT_D029|ln -sfn|g' /usr/local/bin/release-link.sh
chmod +x /usr/local/bin/release-link.sh
ls -l /usr/local/bin/release-link.sh && head -n 25 /usr/local/bin/release-link.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/release-link.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
