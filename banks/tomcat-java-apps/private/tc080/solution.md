```bash
grep -n 'LEGACY_DRIFT_TC080' /opt/tomcat-data/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC080|-Xmx1280m|g' /opt/tomcat-data/bin/setenv.sh
chmod +x /opt/tomcat-data/bin/setenv.sh
ls -l /opt/tomcat-data/bin/setenv.sh && head -n 25 /opt/tomcat-data/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-data/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
