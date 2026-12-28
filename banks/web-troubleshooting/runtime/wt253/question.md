# Fix Tomcat Wrong Shutdown Port (cdn)

Production incident on **`cdn`**: `/opt/tomcat-fix-cdn/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
