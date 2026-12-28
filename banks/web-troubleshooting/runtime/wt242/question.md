# Fix Tomcat Wrong Shutdown Port (admin)

Production incident on **`admin`**: `/opt/tomcat-fix-admin/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
