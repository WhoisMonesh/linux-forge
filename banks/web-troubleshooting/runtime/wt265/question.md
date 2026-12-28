# Fix Tomcat Wrong Shutdown Port (events)

Production incident on **`events`**: `/opt/tomcat-fix-events/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
