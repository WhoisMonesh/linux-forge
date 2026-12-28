Inspect `/opt/tomcat-invoice/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/invoiceDS"` without deleting the rest of the file.
