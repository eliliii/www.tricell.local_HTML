<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>

<head>
<style>
#personnel {
	width: 716px;
	border-collapse: collapse;
	border: 0px;
	cell-spacing: 0px;
	padding: 0px;
}
#personnel td {
	padding: 0px;
	border: 1px solid;
	border-color: #000000;
	border-collapse: collapse;
	vertical-align: middle;
	font-family: arial;
}
td.infoheadinglight {
	height: 30px;
	background-color: #b0dfdf;
	text-align: center;
	font-weight: bold;
	font-size: 12px;
	color: #000000;
}
td.infoheadingdark {
	height: 30px;
	background-color: #548d8d;
	font-size: 16px;
	font-weight: bold;
	text-align: left;
	color: #ffffff;
}
td.infolight {
	height: 26px;
	background-color: #ffffff;
	text-align: center;
	font-size: 12px;
	font-weight: bold;
	color: #000000;
}
td.infodark {
	height: 26px;
	padding-left: 5px;
	background-color: #cccccc;
	color: #ffffff;
	font-size: 14px;
	font-weight: bold;
	text-align: left;
}
</style>
</head>

<body>

<table id="personnel">
 <tr>
  <td class="infoheadinglight" width="130">EMPLOYEE CODE</td>
  <td class="infoheadingdark" width="210">NAME</td>
  <td class="infoheadinglight" width="130">SIGNATURE DATE</td>
  <td class="infoheadinglight" width="130">RANK</td>
  <td class="infoheadinglight" width="116">ACCESS LEVEL</td>
 </tr>

	<xsl:for-each select="personnelRegistry/employee">
	 <tr>
	  <td class="infolight" width="130"><xsl:value-of select="employeeCode" /></td>
	  <td class="infodark" width="210"><xsl:value-of select="name" /></td>
	  <td class="infolight" width="130"><xsl:value-of select="signatureDate" /></td>
	  <td class="infolight" width="130"><xsl:value-of select="rank" /></td>
	  <td class="infolight" width="116"><big><big><xsl:value-of select="securityAccessLevel" /></big></big></td>
	 </tr>
	</xsl:for-each>

</table>

</body>

</html>


</xsl:template>
</xsl:stylesheet>