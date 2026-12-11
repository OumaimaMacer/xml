<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    exclude-result-prefixes="xs math"
    version="3.0">
    <xsl:template match="/">
        <html>
                <titre>Tp - Biblio</titre>
        </html>
        <body>
            <h1>Bibliothéque</h1>
            <xsl:for-each select="biblio/etudiant">
                <ul>
                    <li>Code : <xsl:value-of select="@code"/></li>
                    <li>Nom : <xsl:value-of select="@nom"/></li>
                    <li>Prenom : <xsl:value-of select="@prenom"/></li>
                    <li>Age : <xsl:value-of select="@code"/></li>
                </ul>
                <table border="1" width="80%">
                    <tr>
                        <th>ID</th><th>Titre</th><th>Date</th><th>Rendu</th>
                    </tr>
                    <xsl:for-each select="livre[@rendu='non']">
                    <tr>
                        <td><xsl:value-of select="@id"/></td>
                        <td><xsl:value-of select="@titre"/></td>
                        <td><xsl:value-of select="@datePret"/></td>
                        <td><xsl:value-of select="@rendu"/></td>
                    </tr>
                    </xsl:for-each>
                    <tr>
                        <td colspan="3">Nombre de livre empruntés</td>
                        <td><xsl:value-of select="count(livre)"/></td>
                    </tr>
                    <tr>
                        <td colspan="3">Nombre de livre Non Rendu</td>
                        <td><xsl:value-of select="count(livre[@rendu='non'])"/></td>
                    </tr>
                    <tr>
                        <td colspan="3">Nombre de livre Rendu</td>
                        <td><xsl:value-of select="count(livre[@rendu='oui'])"/></td>
                    </tr>
                </table>
            </xsl:for-each>
        </body>
    </xsl:template>
</xsl:stylesheet>