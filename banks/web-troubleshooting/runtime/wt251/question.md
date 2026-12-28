# Fix Tomcat Invalid Connector Port (cart)

Tomcat for `cart` fails to bind because `/opt/tomcat-fix-cart/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
