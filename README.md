# TP_XML_DTD_XSL_SVG_METEO-

Projet réalisé dans le cadre du module **XML / DTD / XSD / XSL / SVG**. L'objectif est de modéliser, valider et transformer un rapport de mesures de températures des différentes villes.

## 📁 Structure du projet

| Fichier | Description |
| :--- | :--- |
| [ArbreXML.txt](./ArbreXML.txt) | Représentation graphique de l'arbre XML |
| [Document XML - meteo_xsd.xml](./Document%20XML%20-%20meteo_xsd.xml) | Document XML valide basé sur le schéma XML |
| [Document XML Valide.xml](./Document%20XML%20Valide.xml) | Document XML valide basé sur la DTD |
| [Feuille meteo_svg.xsl](./Feuille%20meteo_svg.xsl) | Feuille de style XSLT pour transformer en SVG |
| [Feuille - meteo.xsl](./Feuille%20-%20meteo.xsl) | Feuille de style XSLT pour transformer en HTML |
| [Schéma XML - meteo.xsd](./Sch%C3%A9ma%20XML%20-%20meteo.xsd) | Schéma XML (XSD) qui valide la structure et les types |
| [meteo.dtd](./meteo.dtd) | DTD qui définit la structure du document XML |
| [meteo_svg.xml](./meteo_svg.xml) | XML lié à la feuille SVG |
| [rapport.html](./rapport.html) | Résultat HTML après transformation XSL |

## 📸 Screenshot 1 : Résultat HTML après Transformation XSL

<img width="791" height="629" alt="image" src="https://github.com/user-attachments/assets/24d3d20d-495a-48c2-bc3f-cb5630474be0" />


## 📸 Screenshot 2 : Histogramme SVG Animé après Transformation XSL

<img width="958" height="479" alt="image" src="https://github.com/user-attachments/assets/f1760e0f-2e10-42d6-a610-14bf651f18fd" />


> **Mesure du 2006-1-1 - 8 villes**
> **Ville la plus chaude : Ouarzazat 29°**
> **Ville la plus froide : Fes 18°**

## 🌳 Structure XML

```xml
<meteo>
  <mesure date="2006-1-1">
    <ville nom="Casa" temperature="22" />
    <ville nom="Rabat" temperature="20" />
    <ville nom="Fes" temperature="18" />
    <ville nom="Oujda" temperature="19" />
    <ville nom="Tanger" temperature="25" />
    <ville nom="Marrakech" temperature="28" />
    <ville nom="Ouarzazat" temperature="29" />
    <ville nom="Agadir" temperature="20" />
  </mesure>
</meteo>
