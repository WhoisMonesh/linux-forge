# Fix Tomcat Invalid Connector Port (checkout)

Tomcat for `checkout` fails to bind because `/opt/tomcat-fix-checkout/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
