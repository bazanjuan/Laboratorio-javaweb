package com.techstore.modelo;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

public class ProductoDAO {

    // ===== SIMULA BASE DE DATOS =====
    private static final List<Producto> inventario = new ArrayList<>();
    private static final AtomicInteger contadorId = new AtomicInteger(1);

    // ===== DATOS INICIALES =====
    static {
        inventario.add(new Producto(contadorId.getAndIncrement(),
                "Laptop Dell XPS 15", "Computadoras", 1299.99, 15));

        inventario.add(new Producto(contadorId.getAndIncrement(),
                "Mouse Logitech MX Master 3", "Periféricos", 89.99, 42));

        inventario.add(new Producto(contadorId.getAndIncrement(),
                "Monitor Samsung 27\"", "Monitores", 349.99, 8));

        inventario.add(new Producto(contadorId.getAndIncrement(),
                "Teclado Mecánico Keychron K2", "Periféricos", 119.99, 25));
    }

    // =====================================================
    // LISTAR TODOS
    // =====================================================
    public List<Producto> obtenerTodos() {
        return new ArrayList<>(inventario);
    }

    // =====================================================
    // BUSCAR POR ID
    // =====================================================
    public Producto obtenerPorId(int id) {
        for (Producto p : inventario) {
            if (p.getId() == id) {
                return p;
            }
        }
        return null;
    }

    // =====================================================
    // AGREGAR PRODUCTO
    // =====================================================
    public void agregar(Producto p) {
        p.setId(contadorId.getAndIncrement());
        inventario.add(p);
    }

    // =====================================================
    // ELIMINAR PRODUCTO
    // =====================================================
    public boolean eliminar(int id) {
        return inventario.removeIf(p -> p.getId() == id);
    }
}