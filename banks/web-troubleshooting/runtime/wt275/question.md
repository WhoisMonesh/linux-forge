# Fix Tomcat Wrong Shutdown Port (geo)

Production incident on **`geo`**: `/opt/tomcat-fix-geo/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
