# Fix Apache Invalid Directive Syntax (blog)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-blog.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
