```bash
grep -n 'LEGACY_DRIFT_TC071' /opt/tomcat-cart/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC071|-Xmx1024m|g' /opt/tomcat-cart/bin/setenv.sh
chmod +x /opt/tomcat-cart/bin/setenv.sh
ls -l /opt/tomcat-cart/bin/setenv.sh && head -n 25 /opt/tomcat-cart/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-cart/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
