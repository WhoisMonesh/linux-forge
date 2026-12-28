# Fix Tomcat Wrong Shutdown Port (analytics)

Production incident on **`analytics`**: `/opt/tomcat-fix-analytics/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
