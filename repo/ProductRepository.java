package com.munatex.web.controllers.repo;

import java.util.Map;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.ArrayList;

public class ProductRepository {

    private static final Map<Integer, com.munatex.web.models.Product> DATA = new LinkedHashMap<>();

    static {
        DATA.put(1, p(1, "Bomber Jacket Premium",
                "Chaqueta bomber moderna y versátil",
                "Casacas", "products/bomber.jpg", 299.90, 15));

        DATA.put(2, p(2, "Vestido Floral Elegante",
                "Vestido con estampado floral delicado",
                "Vestidos", "products/floral.jpg", 189.50, 25));

        DATA.put(3, p(3, "Pantalón Denim Clásico",
                "Denim de corte recto y cómodo",
                "Pantalones", "products/denim.jpg", 159.90, 30));

        DATA.put(4, p(4, "Pantalón Palazzo Cómodo",
                "Palazzo de corte amplio y ligero",
                "Pantalones", "products/palazzo.jpg", 149.90, 20));
    }

    private static com.munatex.web.models.Product p(int id, String name, String desc,
                                                    String category, String image,
                                                    double price, int stock) {
        com.munatex.web.models.Product x = new com.munatex.web.models.Product();
        x.setId(id);
        x.setName(name);
        x.setDescription(desc);
        x.setCategory(category);
        x.setImage(image);     // relativo a /assets/img/
        x.setPrice(price);
        x.setStock(stock);
        return x;
    }

    public static List<com.munatex.web.models.Product> findAll() {
        return new ArrayList<>(DATA.values());
    }

    public static com.munatex.web.models.Product findById(int id) {
        return DATA.get(id);
    }
}
