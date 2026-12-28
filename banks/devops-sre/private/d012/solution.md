```bash
grep -n 'LEGACY_PROBE_CMD_d012' /usr/local/bin/http-probe.sh
sed -i 's|LEGACY_PROBE_CMD_d012|curl -sf|g' /usr/local/bin/http-probe.sh
chmod +x /usr/local/bin/http-probe.sh
ls -l /usr/local/bin/http-probe.sh && head -n 25 /usr/local/bin/http-probe.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/http-probe.sh` contained a drifted/misconfigured value (`LEGACY_PROBE_CMD_d012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
