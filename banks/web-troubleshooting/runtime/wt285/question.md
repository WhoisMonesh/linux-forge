# Fix Tomcat Insufficient 64m Heap OOM (assets)

Production incident on **`assets`**: `/opt/tomcat-fix-assets/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
