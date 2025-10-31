package com.munatex.web.controllers.model;

import com.munatex.web.models.Product;

public class CartItem {
    private final Product product;
    private int qty;

    public CartItem(Product product, int qty){ this.product = product; this.qty = qty; }

    public Product getProduct(){ return product; }
    public int getQty(){ return qty; }
    public void setQty(int qty){ this.qty = qty; }

    // Alias para compatibilidad
    public int getQuantity(){ return getQty(); }
}
