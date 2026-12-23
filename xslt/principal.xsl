<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:include href="validation.xsl"/>
  <xsl:include href="affichage.xsl"/>
  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <xsl:if test="not(grille)"><xsl:message terminate="yes">Racine grille attendue.</xsl:message></xsl:if>
    <xsl:for-each select="grille">
      <xsl:variable name="etat">
        <xsl:call-template name="est-valide"/>
      </xsl:variable>
      <xsl:if test="normalize-space($etat)!='oui' and normalize-space($etat)!='non'">
        <xsl:message terminate="yes">est-valide doit renvoyer oui ou non.</xsl:message>
      </xsl:if>
      <xsl:apply-templates select="." mode="affichage">
        <xsl:with-param name="valide" select="normalize-space($etat)"/>
      </xsl:apply-templates>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
