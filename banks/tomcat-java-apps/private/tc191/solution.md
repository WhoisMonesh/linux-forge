```bash
mkdir -p /opt/tomcat-cart/conf
cat <<'EOF' > /opt/tomcat-cart/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-cart" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-cart/conf/tomcat-users.xml
```
