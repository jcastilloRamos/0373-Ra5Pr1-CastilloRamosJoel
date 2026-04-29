<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <body>
        <h1>Biblioteca</h1>

        <!-- Ejercicio 3: clase CSS según el estado del libro -->
        <style>
          .disponible { color: green; }
          .prestat { color: red; }
        </style>

        <ul>
          <xsl:for-each select="biblioteca/llibre">
            <li>
              <xsl:attribute name="class">
                <xsl:value-of select="@estat"/>
              </xsl:attribute>
              <!-- Ejercicio 2: una línea por libro: Título - Autor - Año -->
              <xsl:value-of select="titol"/> — 
              <xsl:value-of select="autor"/> — 
              <xsl:value-of select="any"/>
            </li>
          </xsl:for-each>
        </ul>

        <!-- Ejercicio 4: total de libros -->
        <p>Total de libros: <xsl:value-of select="count(biblioteca/llibre)"/></p>

        <!-- Ejercicio 5: precio medio -->
        <p>Precio medio: 
          <xsl:value-of select="sum(biblioteca/llibre/preu) div count(biblioteca/llibre)"/>€
        </p>

      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>