# Fix Tomcat Wrong Shutdown Port (cart)

Production incident on **`cart`**: `/opt/tomcat-fix-cart/conf/server.xml` contains a misconfiguration (`port="0"`). Diagnose and repair it to `Connector port="8080"`.
