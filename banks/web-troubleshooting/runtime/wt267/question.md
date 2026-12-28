# Fix Tomcat Wrong Shutdown Port (feed)

Production incident on **`feed`**: `/opt/tomcat-fix-feed/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
