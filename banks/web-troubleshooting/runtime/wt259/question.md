# Fix Tomcat Wrong Shutdown Port (dashboard)

Production incident on **`dashboard`**: `/opt/tomcat-fix-dashboard/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
