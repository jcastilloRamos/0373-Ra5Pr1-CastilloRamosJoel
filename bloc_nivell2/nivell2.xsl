<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ejercicio 1 y 2: título y autor del primer libro -->
        <p>Títol: <xsl:value-of select="biblioteca/llibre[1]/titol"/></p>
        <p>Autor: <xsl:value-of select="biblioteca/llibre[1]/autor"/></p>

        <!-- Ejercicio 3: código de la revista -->
        <p>Codi revista: <xsl:value-of select="biblioteca/revista/@codi"/></p>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>