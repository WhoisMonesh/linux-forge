Inspect `/opt/tomcat-billing/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/billingDS"` without deleting the rest of the file.
