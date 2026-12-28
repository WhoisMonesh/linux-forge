```bash
grep -n 'LEGACY_DRIFT_TC090' /opt/tomcat-flags/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC090|-Xmx1792m|g' /opt/tomcat-flags/bin/setenv.sh
chmod +x /opt/tomcat-flags/bin/setenv.sh
ls -l /opt/tomcat-flags/bin/setenv.sh && head -n 25 /opt/tomcat-flags/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-flags/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
