/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.techstore.modelo;

/**
 *
 * @author almafuerte
 */

public class Producto {
    private int    id;
    private String nombre;
    private String categoria;
    private double precio;
    private int    stock;
    // Constructor vacío
    public Producto() {}
    // Constructor completo
    public Producto(int id, String nombre, String categoria, double precio, int stock) {
        this.id        = id;
        this.nombre    = nombre;
        this.categoria = categoria;
        this.precio    = precio;
        this.stock     = stock;
    }
    // Getters y Setters
    public int    getId()        { return id; }
    public void   setId(int id)  { this.id = id; }
    public String getNombre()    { return nombre; }
    public void   setNombre(String nombre) { this.nombre = nombre; }
    public String getCategoria() { return categoria; }
    public void   setCategoria(String c) { this.categoria = c; }
    public double getPrecio()    { return precio; }
    public void   setPrecio(double precio) { this.precio = precio; }
    public int    getStock()     { return stock; }
    public void   setStock(int stock) { this.stock = stock; }
}

