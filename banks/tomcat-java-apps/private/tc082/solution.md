```bash
grep -n 'LEGACY_DRIFT_TC082' /opt/tomcat-downloads/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC082|-Xmx1792m|g' /opt/tomcat-downloads/bin/setenv.sh
chmod +x /opt/tomcat-downloads/bin/setenv.sh
ls -l /opt/tomcat-downloads/bin/setenv.sh && head -n 25 /opt/tomcat-downloads/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-downloads/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
