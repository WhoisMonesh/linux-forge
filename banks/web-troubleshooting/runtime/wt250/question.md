# Fix Tomcat Wrong Shutdown Port (booking)

Production incident on **`booking`**: `/opt/tomcat-fix-booking/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
