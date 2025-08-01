<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <head>
        <title>Restaurant Menu</title>
        <style>
          body {
            font-family: Arial;
            background-color: #fff8f0;
            padding: 20px;
          }
          table {
            border-collapse: collapse;
            width: 60%;
            margin: auto;
          }
          th, td {
            border: 1px solid #888;
            padding: 10px;
            text-align: left;
          }
          th {
            background-color: #f4a261;
            color: white;
          }
          td {
            background-color: #ffe8d6;
          }
        </style>
      </head>
      <body>
        <h2 style="text-align:center;">🍽️ Junkfood Restaurant Menu</h2>
        <table>
          <tr>
            <th>Item Name</th>
            <th>Price (Rs)</th>
            <th>Category</th>
          </tr>
          <xsl:for-each select="menu/item">
            <tr>
              <td><xsl:value-of select="name"/></td>
              <td><xsl:value-of select="price"/></td>
              <td><xsl:value-of select="category"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
