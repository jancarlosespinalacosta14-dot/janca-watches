<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Parámetros dinámicos controlados desde catalog.html -->
  <xsl:param name="categoria" select="'todas'"/>
  <xsl:param name="soloStock" select="'no'"/>
  <xsl:param name="orden" select="'defecto'"/>
  <xsl:param name="vista" select="'tarjetas'"/>

  <xsl:template match="/catalogo">
    <xsl:variable name="moneda" select="@moneda"/>
    <xsl:variable name="productosFiltrados" select="producto[($categoria = 'todas' or @categoria = $categoria) and ($soloStock = 'no' or number(stock) &gt; 0)]"/>

    <div class="xslt-summary" role="status" aria-live="polite">
      <div class="xslt-summary__meta">
        <p>
          Mostrando <strong><xsl:value-of select="count($productosFiltrados)"/></strong> de
          <strong><xsl:value-of select="count(producto)"/></strong> relojes en colección
        </p>
      </div>
    </div>

    <xsl:choose>
      <xsl:when test="count($productosFiltrados) = 0">
        <div class="empty-state" role="region" aria-label="Sin resultados">
          <h3>No hay modelos en esta selección</h3>
          <p>Prueba cambiando la colección o mostrando también los modelos bajo pedido.</p>
        </div>
      </xsl:when>

      <xsl:when test="$vista = 'tabla'">
        <div class="table-responsive" tabindex="0" role="region" aria-label="Tabla comparativa del catálogo XML">
          <table class="data-table">
            <caption>Colección de relojes Invicta · JANCA WATCHES (<xsl:value-of select="$moneda"/>)</caption>
            <thead>
              <tr>
                <th scope="col">Código</th>
                <th scope="col">Reloj</th>
                <th scope="col">Colección</th>
                <th scope="col">Marca / Modelo</th>
                <th scope="col">Característica</th>
                <th scope="col">Garantía</th>
                <th scope="col">Estado</th>
                <th scope="col">Precio (<xsl:value-of select="$moneda"/>)</th>
              </tr>
            </thead>
            <tbody>
              <xsl:choose>
                <xsl:when test="$orden = 'precio-asc'">
                  <xsl:apply-templates select="$productosFiltrados" mode="fila">
                    <xsl:sort select="number(precio)" data-type="number" order="ascending"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$orden = 'precio-desc'">
                  <xsl:apply-templates select="$productosFiltrados" mode="fila">
                    <xsl:sort select="number(precio)" data-type="number" order="descending"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$orden = 'nombre'">
                  <xsl:apply-templates select="$productosFiltrados" mode="fila">
                    <xsl:sort select="nombre" data-type="text" order="ascending"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="$productosFiltrados" mode="fila"/>
                </xsl:otherwise>
              </xsl:choose>
            </tbody>
          </table>
        </div>
      </xsl:when>

      <xsl:otherwise>
        <div class="catalog-grid">
          <xsl:choose>
            <xsl:when test="$orden = 'precio-asc'">
              <xsl:apply-templates select="$productosFiltrados" mode="tarjeta">
                <xsl:sort select="number(precio)" data-type="number" order="ascending"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$orden = 'precio-desc'">
              <xsl:apply-templates select="$productosFiltrados" mode="tarjeta">
                <xsl:sort select="number(precio)" data-type="number" order="descending"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$orden = 'nombre'">
              <xsl:apply-templates select="$productosFiltrados" mode="tarjeta">
                <xsl:sort select="nombre" data-type="text" order="ascending"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="$productosFiltrados" mode="tarjeta"/>
            </xsl:otherwise>
          </xsl:choose>
        </div>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tarjeta individual de reloj -->
  <xsl:template match="producto" mode="tarjeta">
    <article data-category="{@categoria}">
      <xsl:attribute name="class">
        <xsl:text>watch-card</xsl:text>
        <xsl:if test="@destacado = 'si'"> watch-card--featured</xsl:if>
      </xsl:attribute>
      <div class="watch-card__media">
        <img src="{imagen}" alt="{nombre} ({marca} {modelo})" loading="lazy" width="400" height="300"/>
        <span class="watch-card__tag">
          <xsl:choose>
            <xsl:when test="@categoria = 'ProDiver'">Pro Diver</xsl:when>
            <xsl:when test="@categoria = 'Cronografos'">Cronógrafos</xsl:when>
            <xsl:otherwise><xsl:value-of select="@categoria"/></xsl:otherwise>
          </xsl:choose>
        </span>
      </div>

      <div class="watch-card__body">
        <div class="watch-card__top">
          <div>
            <span class="watch-card__meta"><xsl:value-of select="marca"/> · Modelo <xsl:value-of select="modelo"/></span>
            <h3 class="watch-card__title"><xsl:value-of select="nombre"/></h3>
          </div>
          <span class="watch-card__price">RD$ <xsl:value-of select="format-number(number(precio), '#,##0.00')"/></span>
        </div>

        <p class="watch-card__desc"><xsl:value-of select="descripcion"/></p>

        <ul class="spec-list" aria-label="Características del reloj">
          <xsl:for-each select="especificaciones/spec">
            <li>
              <span class="spec-list__key"><xsl:value-of select="@nombre"/></span>
              <span class="spec-list__val"><xsl:value-of select="."/></span>
            </li>
          </xsl:for-each>
        </ul>
      </div>

      <footer class="watch-card__footer">
        <xsl:choose>
          <xsl:when test="number(stock) &gt; 5">
            <span class="stock-label stock-label--ok">Disponible (<xsl:value-of select="stock"/>)</span>
          </xsl:when>
          <xsl:when test="number(stock) &gt; 0">
            <span class="stock-label stock-label--low">Pocas unidades (<xsl:value-of select="stock"/>)</span>
          </xsl:when>
          <xsl:otherwise>
            <span class="stock-label stock-label--out">Bajo pedido</span>
          </xsl:otherwise>
        </xsl:choose>
        <a class="btn btn--sm btn--outline" href="contact.html?producto={@id}">Consultar</a>
      </footer>
    </article>
  </xsl:template>

  <!-- Fila de tabla accesible -->
  <xsl:template match="producto" mode="fila">
    <tr>
      <th scope="row"><code><xsl:value-of select="@id"/></code></th>
      <td><strong><xsl:value-of select="nombre"/></strong></td>
      <td>
        <xsl:choose>
          <xsl:when test="@categoria = 'ProDiver'">Pro Diver</xsl:when>
          <xsl:when test="@categoria = 'Cronografos'">Cronógrafos</xsl:when>
          <xsl:otherwise><xsl:value-of select="@categoria"/></xsl:otherwise>
        </xsl:choose>
      </td>
      <td><xsl:value-of select="marca"/> · <span class="text-muted"><xsl:value-of select="modelo"/></span></td>
      <td><xsl:value-of select="especificaciones/spec[1]/@nombre"/>: <xsl:value-of select="especificaciones/spec[1]"/></td>
      <td><xsl:value-of select="garantia"/></td>
      <td>
        <xsl:choose>
          <xsl:when test="number(stock) &gt; 0">
            <span class="stock-label stock-label--ok"><xsl:value-of select="stock"/> uds.</span>
          </xsl:when>
          <xsl:otherwise>
            <span class="stock-label stock-label--out">Bajo pedido</span>
          </xsl:otherwise>
        </xsl:choose>
      </td>
      <td class="num-cell"><strong>RD$ <xsl:value-of select="format-number(number(precio), '#,##0.00')"/></strong></td>
    </tr>
  </xsl:template>
</xsl:stylesheet>
