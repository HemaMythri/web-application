<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Health &amp; Fitness Center Services</title>
    <style>
        body { font-family: Arial; background-color: #f0fff0; }
        h2 { text-align: center; color: darkgreen; }
        table { border-collapse: collapse; margin: auto; width: 80%; }
        th { background-color: darkgreen; color: white; padding: 8px; }
        td { padding: 8px; text-align: center; }
        tr:nth-child(even) { background-color: #dfffdc; }
    </style>
</head>

<body>

<h2>Health &amp; Fitness Center Services</h2>

<table border="1">
<tr>
    <th>Item ID</th>
    <th>Name</th>
    <th>Category</th>
    <th>Duration</th>
    <th>Trainer</th>
    <th>Fee</th>
</tr>

<xsl:for-each select="HealthFitnessCenter/Item">
<tr>
    <td><xsl:value-of select="ItemID"/></td>
    <td><xsl:value-of select="Name"/></td>
    <td><xsl:value-of select="Category"/></td>
    <td><xsl:value-of select="Duration"/></td>
    <td><xsl:value-of select="Trainer"/></td>
    <td>₹<xsl:value-of select="Fee"/></td>
</tr>
</xsl:for-each>

</table>

</body>
</html>

</xsl:template>
</xsl:stylesheet>
