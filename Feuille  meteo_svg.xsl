<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html>
      <head><title>Histogramme Températures</title></head>
      <body style="font-family:Arial; text-align:center;">
        <h2>Histogramme des Températures - <xsl:value-of select="meteo/mesure[1]/@date"/></h2>
        <svg width="900" height="450" style="border:1px solid black; background:#f9f9f9;">
          <!-- Axe Y -->
          <line x1="50" y1="20" x2="50" y2="380" stroke="black"/>
          <!-- Axe X -->
          <line x1="50" y1="380" x2="850" y2="380" stroke="black"/>
          <xsl:for-each select="meteo/mesure[1]/ville">
            <xsl:variable name="x" select="60 + (position()-1)*95"/>
            <xsl:variable name="h" select="@temperature * 10"/>
            <!-- Barre animée -->
            <rect x="{$x}" y="{380 - $h}" width="60" height="{$h}" fill="#007BFF">
              <animate attributeName="height" from="0" to="{$h}" dur="1.5s" fill="freeze"/>
              <animate attributeName="y" from="380" to="{380 - $h}" dur="1.5s" fill="freeze"/>
            </rect>
            <!-- Valeur -->
            <text x="{$x + 30}" y="{380 - $h - 10}" text-anchor="middle" font-weight="bold">
              <xsl:value-of select="@temperature"/>°
            </text>
            <!-- Nom ville -->
            <text x="{$x + 30}" y="400" text-anchor="middle">
              <xsl:value-of select="@nom"/>
            </text>
          </xsl:for-each>
        </svg>
        <p>Mesure du <xsl:value-of select="meteo/mesure[1]/@date"/> - 8 villes</p>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>