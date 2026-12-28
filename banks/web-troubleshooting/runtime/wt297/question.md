# Fix Tomcat Insufficient 64m Heap OOM (config)

Production incident on **`config`**: `/opt/tomcat-fix-config/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
