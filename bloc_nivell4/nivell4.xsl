<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ejercicio 1: solo disponibles -->
        <h2>Libros disponibles</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre[@estat='disponible']">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicio 2: precio superior a 12 -->
        <h2>Precio superior a 12</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre[preu > 12]">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicios 3 y 4: libro antiguo + estado -->
        <h2>Todos los libros</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre">
            <li>
              <xsl:value-of select="titol"/>
              <xsl:if test="any &lt; 1980"> — Llibre antic</xsl:if>
              <xsl:choose>
                <xsl:when test="@estat='prestat'"> — En préstec</xsl:when>
                <xsl:otherwise> — Disponible</xsl:otherwise>
              </xsl:choose>
            </li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicio 5: fantasia o distopia -->
        <h2>Fantasia o Distopia</h2>
        <ul>
          <xsl:for-each select="biblioteca/llibre[genere='fantasia' or genere='distopia']">
            <li><xsl:value-of select="titol"/></li>
          </xsl:for-each>
        </ul>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>