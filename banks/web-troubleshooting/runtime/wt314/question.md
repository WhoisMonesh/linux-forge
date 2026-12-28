# Fix Tomcat Insufficient 64m Heap OOM (gateway)

Production incident on **`gateway`**: `/opt/tomcat-fix-gateway/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
