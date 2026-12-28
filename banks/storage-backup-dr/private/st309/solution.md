```bash
grep -n 'LEGACY_DRIFT_ST309' /usr/local/bin/restic-mesh.sh
sed -i 's|LEGACY_DRIFT_ST309|restic backup /srv/mesh|g' /usr/local/bin/restic-mesh.sh
chmod +x /usr/local/bin/restic-mesh.sh
ls -l /usr/local/bin/restic-mesh.sh && head -n 25 /usr/local/bin/restic-mesh.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-mesh.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
