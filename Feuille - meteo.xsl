<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html>
      <head><title>Températures des villes</title></head>
      <body style="font-family:Arial; text-align:center;">
        <h2 style="color:#007BFF;">Températures des villes</h2>
        <xsl:for-each select="meteo/mesure">
          <h3>Date : <xsl:value-of select="@date"/></h3>
          <table border="1" cellpadding="8" cellspacing="0" align="center">
            <tr style="background:#007BFF; color:white;">
              <th>Ville</th><th>Température (°C)</th>
            </tr>
            <xsl:for-each select="ville">
              <tr>
                <td><xsl:value-of select="@nom"/></td>
                <td><xsl:value-of select="@temperature"/> °C</td>
              </tr>
            </xsl:for-each>
          </table><br/>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>