<%-- 
    Document   : lista
    Created on : 11 jun 2026, 8:51:22 p. m.
    Author     : almafuerte
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>TechStore — Inventario</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilo.css">
    </head>
    <style>

/* ===== Reset ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #0f172a, #1e293b);
    color: #f1f5f9;
    min-height: 100vh;
}

/* ===== Header ===== */
header {
    background: rgba(15, 23, 42, 0.95);
    padding: 25px;
    text-align: center;
    box-shadow: 0 5px 20px rgba(0,0,0,.4);
}

header h1 {
    font-size: 2rem;
    color: #38bdf8;
    letter-spacing: 1px;
}

/* ===== Main ===== */
main {
    width: 90%;
    max-width: 1200px;
    margin: 40px auto;
}

/* ===== Acciones ===== */
.acciones {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    gap: 20px;
    flex-wrap: wrap;
}

/* ===== Botón agregar ===== */
.btn-nuevo {
    background: linear-gradient(135deg, #22c55e, #16a34a);
    color: white;
    text-decoration: none;
    padding: 12px 22px;
    border-radius: 10px;
    font-weight: bold;
    transition: .3s;
    box-shadow: 0 5px 15px rgba(34,197,94,.4);
}

.btn-nuevo:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(34,197,94,.6);
}

/* ===== Buscador ===== */
.form-buscar {
    display: flex;
    align-items: center;
    gap: 10px;
}

.input-buscar {
    width: 180px;
    height: 46px;
    padding: 0 15px;
    border: none;
    border-radius: 10px;
    background: #2b3648;
    color: white;
    font-size: 15px;
    transition: .3s;
}

.input-buscar::placeholder {
    color: #b0b8c4;
}

.input-buscar:focus {
    outline: none;
    box-shadow: 0 0 0 3px rgba(56,189,248,.4);
}

.btn-buscar {
    height: 46px;
    padding: 0 20px;
    border: none;
    border-radius: 10px;
    background: linear-gradient(135deg,#2563eb,#1d4ed8);
    color: white;
    font-weight: bold;
    cursor: pointer;
    transition: .3s;
}

.btn-buscar:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(37,99,235,.5);
}

/* ===== Aviso ===== */
.aviso {
    background: rgba(239,68,68,.15);
    border-left: 5px solid #ef4444;
    padding: 15px;
    border-radius: 8px;
    font-size: 1rem;
    text-align: center;
}

/* ===== Tabla ===== */
.tabla-inventario {
    width: 100%;
    border-collapse: collapse;
    overflow: hidden;
    border-radius: 12px;
    background: rgba(255,255,255,.05);
    backdrop-filter: blur(8px);
    box-shadow: 0 10px 30px rgba(0,0,0,.3);
}

.tabla-inventario thead {
    background: #2563eb;
}

.tabla-inventario th {
    padding: 16px;
    text-align: left;
    color: white;
    font-size: .95rem;
}

.tabla-inventario td {
    padding: 14px 16px;
    border-bottom: 1px solid rgba(255,255,255,.08);
}

.tabla-inventario tbody tr {
    transition: .25s;
}

.tabla-inventario tbody tr:hover {
    background: rgba(59,130,246,.15);
    transform: scale(1.01);
}

/* ===== Stock bajo ===== */
.stock-bajo {
    background: rgba(239,68,68,.18);
}

.stock-bajo:hover {
    background: rgba(239,68,68,.28) !important;
}

/* ===== FILA ENCONTRADA ===== */
.producto-encontrado {
    background: #ffe066 !important;
    color: #111;
    font-weight: bold;
    animation: parpadear .8s infinite;
}

@keyframes parpadear {
    0% { background: #ffe066; }
    50% { background: #ffb703; }
    100% { background: #ffe066; }
}

/* ===== Botón eliminar ===== */
.btn-eliminar {
    background: #ef4444;
    color: white;
    text-decoration: none;
    padding: 8px 14px;
    border-radius: 8px;
    transition: .3s;
    font-weight: bold;
}

.btn-eliminar:hover {
    background: #dc2626;
    box-shadow: 0 0 15px rgba(239,68,68,.6);
}

/* ===== Responsive ===== */
@media (max-width: 768px) {

    .tabla-inventario {
        display: block;
        overflow-x: auto;
        white-space: nowrap;
    }

    .acciones {
        justify-content: center;
    }

    header h1 {
        font-size: 1.5rem;
    }
}
</style>
    </style>
    <body>

        <header>
            <h1>TechStore S.A. — Gestión de Inventario</h1>
        </header>

        <main>
            <div class="acciones">

                <a href="${pageContext.request.contextPath}/productos?accion=nuevo"
                   class="btn-nuevo">
                    + Agregar Producto
                </a>

                <form action="${pageContext.request.contextPath}/productos"
                      method="get"
                      class="form-buscar">

                    <input type="hidden" name="accion" value="buscar">

                    <div class="contenedor-busqueda">

                        <input
                            type="number"
                            name="id"
                            class="input-buscar"
                            placeholder="Buscar por ID..."
                            min="1"
                            required>

                        <button type="submit" class="btn-buscar">
                            🔍 Buscar
                        </button>

                    </div>

                </form>

            </div>

            <!-- Mensaje si el inventario está vacío -->
            <c:if test="${empty productos}">
                <p class="aviso">No hay productos registrados en el sistema.</p>
            </c:if>

            <c:if test="${not empty mensaje}">
                <p class="aviso">${mensaje}</p>
            </c:if>


            <!-- Tabla de productos -->
            <c:if test="${not empty productos}">
                <table class="tabla-inventario">
                    <thead>
                        <tr>
                            <th>ID</th><th>Nombre</th><th>Categoría</th>
                            <th>Precio</th><th>Stock</th><th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="prod" items="${productos}">
                            <tr class="${prod.stock < 10 ? 'stock-bajo' : ''} ${productoBuscado == prod.id ? 'producto-encontrado' : ''}">                                <td>${prod.id}</td>
                                <td>${prod.nombre}</td>
                                <td>${prod.categoria}</td>
                                <td>$<fmt:formatNumber value="${prod.precio}"
                                                  minFractionDigits="2" maxFractionDigits="2"/></td>
                                <td>${prod.stock}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/productos?accion=eliminar&id=${prod.id}"
                                       onclick="return confirm('¿Eliminar ${prod.nombre}?')"
                                       class="btn-eliminar">Eliminar</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </main>
    </body>
</html>
