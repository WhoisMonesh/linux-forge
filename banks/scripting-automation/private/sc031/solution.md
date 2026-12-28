```bash
grep -n 'LEGACY_PROBE_CMD_sc031' /opt/scripts/healthcheck/glide.sh
sed -i 's|LEGACY_PROBE_CMD_sc031|curl -sf http://localhost/healthz|g' /opt/scripts/healthcheck/glide.sh
chmod +x /opt/scripts/healthcheck/glide.sh
ls -l /opt/scripts/healthcheck/glide.sh && head -n 25 /opt/scripts/healthcheck/glide.sh
```

**Root cause & fix:** The pre-staged file `/opt/scripts/healthcheck/glide.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_sc031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
