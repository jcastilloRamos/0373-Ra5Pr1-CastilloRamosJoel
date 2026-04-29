<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ejercicio 1: ordenados por año -->
        <h2>Por año</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre">
            <xsl:sort select="any" data-type="number"/>
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicio 2: ordenados por título -->
        <h2>Por título</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre">
            <xsl:sort select="titol"/>
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicio 3: ordenados por precio de mayor a menor -->
        <h2>Por precio (de mayor a menor)</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre">
            <xsl:sort select="preu" data-type="number" order="descending"/>
            <li><xsl:value-of select="titol"/> — <xsl:value-of select="preu"/>€</li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicio 4: tabla ordenada por año -->
        <h2>Tabla por año</h2>
        <table border="1">
          <tr>
            <th>Títol</th>
            <th>Autor</th>
            <th>Any</th>
            <th>Preu</th>
          </tr>
          <xsl:for-each select="biblioteca/llibre">
            <xsl:sort select="any" data-type="number"/>
            <tr>
              <td><xsl:value-of select="titol"/></td>
              <td><xsl:value-of select="autor"/></td>
              <td><xsl:value-of select="any"/></td>
              <td><xsl:value-of select="preu"/></td>
            </tr>
          </xsl:for-each>
        </table>

        <!-- Ejercicio 5: disponibles ordenados por título -->
        <h2>Disponibles por título</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre[@estat='disponible']">
            <xsl:sort select="titol"/>
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>