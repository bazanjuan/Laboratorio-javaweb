package com.techstore.controlador;

import com.techstore.modelo.Producto;
import com.techstore.modelo.ProductoDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/productos")
public class ProductoServlet extends HttpServlet {

    private ProductoDAO dao = new ProductoDAO();

    // ── GET ─────────────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        String accion = req.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {

            case "listar":
                listar(req, resp);
                break;

            case "nuevo":
                req.getRequestDispatcher("/WEB-INF/vistas/formulario.jsp")
                        .forward(req, resp);
                break;

            case "eliminar":
                eliminar(req, resp);
                break;

            case "buscar":
                buscar(req, resp);
                break;

            default:
                listar(req, resp);
        }
    }

    // ── POST ─────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String nombre = req.getParameter("nombre");
        String categoria = req.getParameter("categoria");
        double precio = Double.parseDouble(req.getParameter("precio"));
        int stock = Integer.parseInt(req.getParameter("stock"));

        Producto p = new Producto();
        p.setNombre(nombre);
        p.setCategoria(categoria);
        p.setPrecio(precio);
        p.setStock(stock);

        dao.agregar(p);

        resp.sendRedirect(req.getContextPath() + "/productos");
    }

    // ── LISTAR ─────────────────────────────────────────────
    private void listar(HttpServletRequest req,
                        HttpServletResponse resp)
            throws ServletException, IOException {

        List<Producto> lista = dao.obtenerTodos();

        req.setAttribute("productos", lista);

        req.getRequestDispatcher("/WEB-INF/vistas/lista.jsp")
                .forward(req, resp);
    }

    // ── ELIMINAR ─────────────────────────────────────────────
    private void eliminar(HttpServletRequest req,
                          HttpServletResponse resp)
            throws IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        dao.eliminar(id);

        resp.sendRedirect(req.getContextPath() + "/productos");
    }

    // ── BUSCAR POR ID (NUEVO) ─────────────────────────────
    private void buscar(HttpServletRequest req,
                        HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        Producto producto = dao.obtenerPorId(id);

        List<Producto> lista = dao.obtenerTodos();

        req.setAttribute("productos", lista);

        if (producto != null) {
            req.setAttribute("productoBuscado", id);
        } else {
            req.setAttribute("mensaje", "No existe un producto con ese ID");
        }

        req.getRequestDispatcher("/WEB-INF/vistas/lista.jsp")
                .forward(req, resp);
    }
}