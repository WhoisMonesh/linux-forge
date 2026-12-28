# Fix Tomcat Wrong Shutdown Port (checkout)

Production incident on **`checkout`**: `/opt/tomcat-fix-checkout/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
