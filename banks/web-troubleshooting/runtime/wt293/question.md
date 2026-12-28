# Fix Tomcat Insufficient 64m Heap OOM (cdn)

Production incident on **`cdn`**: `/opt/tomcat-fix-cdn/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
