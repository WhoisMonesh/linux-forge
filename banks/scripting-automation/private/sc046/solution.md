```bash
grep -n 'LEGACY_PROBE_CMD_sc046' /opt/scripts/healthcheck/matrix.sh
sed -i 's|LEGACY_PROBE_CMD_sc046|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/matrix.sh
chmod +x /opt/scripts/healthcheck/matrix.sh
ls -l /opt/scripts/healthcheck/matrix.sh && head -n 25 /opt/scripts/healthcheck/matrix.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/matrix.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
