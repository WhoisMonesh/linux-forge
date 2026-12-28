# Fix Tomcat Insufficient 64m Heap OOM (forum)

Production incident on **`forum`**: `/opt/tomcat-fix-forum/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
