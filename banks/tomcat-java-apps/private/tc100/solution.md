```bash
grep -n 'LEGACY_DRIFT_TC100' /opt/tomcat-identity/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC100|-Xmx2304m|g' /opt/tomcat-identity/bin/setenv.sh
chmod +x /opt/tomcat-identity/bin/setenv.sh
ls -l /opt/tomcat-identity/bin/setenv.sh && head -n 25 /opt/tomcat-identity/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-identity/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
