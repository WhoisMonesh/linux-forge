```bash
grep -n 'legacy_drain_mode' /usr/local/bin/git-tag.sh
sed -i 's|legacy_drain_mode|git status|g' /usr/local/bin/git-tag.sh
chmod +x /usr/local/bin/git-tag.sh
ls -l /usr/local/bin/git-tag.sh && head -n 25 /usr/local/bin/git-tag.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/git-tag.sh` contained a drifted/misconfigured value (`legacy_drain_mode`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
