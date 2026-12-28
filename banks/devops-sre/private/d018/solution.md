```bash
grep -n 'LEGACY_DRIFT_D018' /usr/local/bin/git-tag.sh
sed -i 's|LEGACY_DRIFT_D018|git status|g' /usr/local/bin/git-tag.sh
chmod +x /usr/local/bin/git-tag.sh
ls -l /usr/local/bin/git-tag.sh && head -n 25 /usr/local/bin/git-tag.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/git-tag.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
