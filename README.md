# JANCA WATCHES — Proyecto Final (Diseño de Páginas y Aplicaciones Web I)

Sitio web de **JANCA WATCHES**, tienda enfocada en relojes Invicta originales ubicada en Barahona, República Dominicana. Desarrollado con HTML5 semántico, CSS3 externo, catálogo dinámico generado con XML + XSLT, validación DTD/XSD y compatibilidad con GitHub Pages.

## Estructura de archivos

- `index.html` — Página de inicio con presentación, relojes destacados y razones de confianza.
- `about.html` — Información sobre cómo surge el proyecto, propósito y tabla accesible de opciones de entrega y garantía.
- `catalog.html` — Catálogo dinámico cargado desde `datos.xml` mediante `catalogo.xsl` con filtros por colección, stock, orden y vista en tarjetas o tabla.
- `contact.html` — Formulario con validación HTML5 + JavaScript, información de contacto en República Dominicana y botón directo a WhatsApp.
- `css/styles.css` — Hoja de estilos externa con variables `:root`, Flexbox, Grid, transiciones/animaciones suaves y diseño responsive.
- `js/main.js`, `js/catalog.js`, `js/contact.js` — Menú móvil accesible, transformación XSLT con `XSLTProcessor` y validación del formulario.
- `datos.xml`, `catalogo.dtd`, `catalogo.xsd`, `catalogo.xsl` — Base de 8 relojes Invicta, esquemas de validación y hoja de transformación XSLT.
- `assets/img/` — Logo oficial (`logo-janca.jpg`) e imágenes de los relojes.
- `.nojekyll` — Archivo para servir los recursos estáticos sin interferencia en GitHub Pages.

## Previsualización local (`localhost`)

```powershell
cd "C:\Users\Yancarlos\.gemini\antigravity\scratch\janca-watches"
$l = New-Object System.Net.HttpListener; $l.Prefixes.Add("http://localhost:8080/"); $l.Start()
Start-Process "http://localhost:8080/index.html"
$m = @{".html"="text/html; charset=utf-8";".css"="text/css; charset=utf-8";".js"="application/javascript; charset=utf-8";".xml"="application/xml; charset=utf-8";".xsl"="application/xml; charset=utf-8";".dtd"="text/plain; charset=utf-8";".xsd"="application/xml; charset=utf-8";".jpg"="image/jpeg";".png"="image/png";".svg"="image/svg+xml"}
while ($l.IsListening) { $c = $l.GetContext(); $r = $c.Request.Url.AbsolutePath.TrimStart("/"); if (!$r) { $r = "index.html" }; $f = Join-Path (Get-Location) $r; if (Test-Path $f -PathType Leaf) { $e = [IO.Path]::GetExtension($f).ToLower(); $c.Response.ContentType = if ($m[$e]) { $m[$e] } else { "application/octet-stream" }; $b = [IO.File]::ReadAllBytes($f); $c.Response.ContentLength64 = $b.Length; $c.Response.OutputStream.Write($b,0,$b.Length) } else { $c.Response.StatusCode = 404 }; $c.Response.Close() }
```
