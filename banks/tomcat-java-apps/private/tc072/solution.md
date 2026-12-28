```bash
grep -n 'LEGACY_DRIFT_TC072' /opt/tomcat-catalog/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC072|-Xmx1280m|g' /opt/tomcat-catalog/bin/setenv.sh
chmod +x /opt/tomcat-catalog/bin/setenv.sh
ls -l /opt/tomcat-catalog/bin/setenv.sh && head -n 25 /opt/tomcat-catalog/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-catalog/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
