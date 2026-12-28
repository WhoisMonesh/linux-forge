# Fix Tomcat Invalid Connector Port (accounts)

Tomcat for `accounts` fails to bind because `/opt/tomcat-fix-accounts/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
