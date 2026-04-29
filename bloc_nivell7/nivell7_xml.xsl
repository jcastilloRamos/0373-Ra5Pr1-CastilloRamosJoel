<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <!-- Indicamos que la salida es XML -->
  <xsl:output method="xml" indent="yes"/>

  <xsl:template match="/">
    <obres>
      <xsl:for-each select="biblioteca/llibre">
        <obra>
          <nom><xsl:value-of select="titol"/></nom>
          <escriptor><xsl:value-of select="autor"/></escriptor>
        </obra>
      </xsl:for-each>
    </obres>
  </xsl:template>

</xsl:stylesheet>