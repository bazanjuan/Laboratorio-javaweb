<%-- 
    Document   : formulario
    Created on : 11 jun 2026, 8:52:39 p. m.
    Author     : almafuerte
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>TechStore — Nuevo Producto</title>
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
    color: #f8fafc;
    min-height: 100vh;
}

/* ===== Header ===== */
header {
    background: rgba(15, 23, 42, .95);
    padding: 25px;
    text-align: center;
    box-shadow: 0 5px 20px rgba(0,0,0,.35);
}

header h1 {
    color: #38bdf8;
    font-size: 2rem;
    letter-spacing: 1px;
}

/* ===== Main ===== */
main {
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px 20px;
}

/* ===== Formulario ===== */
.formulario {
    width: 100%;
    max-width: 600px;
    background: rgba(255,255,255,.06);
    backdrop-filter: blur(12px);
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 15px 35px rgba(0,0,0,.35);
    border: 1px solid rgba(255,255,255,.08);
}

/* ===== Campos ===== */
.campo {
    display: flex;
    flex-direction: column;
    margin-bottom: 20px;
}

.campo label {
    margin-bottom: 8px;
    font-weight: 600;
    color: #cbd5e1;
}

.campo input,
.campo select {
    padding: 12px 15px;
    border: 2px solid transparent;
    border-radius: 10px;
    background: rgba(255,255,255,.08);
    color: white;
    font-size: 15px;
    transition: .3s;
}

.campo input::placeholder {
    color: #94a3b8;
}

.campo input:focus,
.campo select:focus {
    outline: none;
    border-color: #38bdf8;
    background: rgba(255,255,255,.12);
    box-shadow: 0 0 15px rgba(56,189,248,.35);
}

/* Para que el select tenga texto negro al desplegar */
.campo select option {
    background: #1e293b;
    color: white;
}

/* ===== Botones ===== */
.botones {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    margin-top: 25px;
}

.btn-guardar,
.btn-cancelar {
    flex: 1;
    padding: 13px;
    text-align: center;
    text-decoration: none;
    border: none;
    border-radius: 10px;
    font-weight: bold;
    font-size: 15px;
    cursor: pointer;
    transition: .3s;
}

/* Guardar */
.btn-guardar {
    background: linear-gradient(135deg, #22c55e, #16a34a);
    color: white;
    box-shadow: 0 6px 18px rgba(34,197,94,.4);
}

.btn-guardar:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(34,197,94,.6);
}

/* Cancelar */
.btn-cancelar {
    background: linear-gradient(135deg, #ef4444, #dc2626);
    color: white;
    box-shadow: 0 6px 18px rgba(239,68,68,.35);
}

.btn-cancelar:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(239,68,68,.55);
}

/* ===== Responsive ===== */
@media (max-width: 600px) {

    .formulario {
        padding: 25px;
    }

    .botones {
        flex-direction: column;
    }

    header h1 {
        font-size: 1.6rem;
    }
}
</style>
<body>
  <header><h1>Agregar Nuevo Producto</h1></header>
  <main>
    <form action="${pageContext.request.contextPath}/productos" method="post" class="formulario">
      <div class="campo">
        <label for="nombre">Nombre del Producto:</label>
        <input type="text" id="nombre" name="nombre" required maxlength="100" placeholder="Ej: Laptop Dell XPS">
      </div>
      <div class="campo">
        <label for="categoria">Categoría:</label>
        <select id="categoria" name="categoria" required>
          <option value="">-- Seleccionar --</option>
          <option value="Computadoras">Computadoras</option>
          <option value="Monitores">Monitores</option>
          <option value="Periféricos">Periféricos</option>
          <option value="Almacenamiento">Almacenamiento</option>
          <option value="Redes">Redes</option>
        </select>
      </div>
      <div class="campo">
        <label for="precio">Precio (USD):</label>
        <input type="number" id="precio" name="precio" step="0.01" min="0.01" required placeholder="0.00">
      </div>
      <div class="campo">
        <label for="stock">Cantidad en Stock:</label>
        <input type="number" id="stock" name="stock" min="0" required placeholder="0">
      </div>
      <div class="botones">
        <button type="submit" class="btn-guardar">Guardar Producto</button>
        <a href="${pageContext.request.contextPath}/productos" class="btn-cancelar">Cancelar</a>
      </div>
    </form>
  </main>
</body>
</html>

