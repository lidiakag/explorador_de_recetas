package com.tunombre.controladores;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.HashMap;

@Controller
@RequestMapping("/recetas")
public class ControladorRecetas {

    private static String[] listaRecetas = {"Pizza", "Espagueti", "Lasaña"};
    private static HashMap<String, String[]> recetasConIngredientes = new HashMap<>();

    public ControladorRecetas() {
        String[] pizza = {"Pan", "Salsa de tomate", "Queso", "Pepperoni"};
        recetasConIngredientes.put("Pizza", pizza);

        String[] espagueti = {"Pasta", "Salsa de tomate", "Carne molida", "Queso parmesano"};
        recetasConIngredientes.put("Espagueti", espagueti);

        String[] lasana = {"Pasta", "Salsa de tomate", "Queso", "Albahaca", "Espinaca", "Champiñones"};
        recetasConIngredientes.put("Lasaña", lasana);
    }

    // GET /recetas
    @GetMapping
    public String obtenerTodasLasRecetas(Model model) {
        model.addAttribute("listaRecetas", listaRecetas);
        return "recetas";
    }

    // GET /recetas/{nombre}
    @GetMapping("/{nombre}")
    public String obtenerRecetaPorNombre(@PathVariable("nombre") String nombre, Model model) {
        String[] ingredientes = recetasConIngredientes.get(nombre);

        model.addAttribute("nombreReceta", nombre);

        if (ingredientes != null) {
            model.addAttribute("ingredientes", ingredientes);
        } else {
            model.addAttribute("mensajeError", "La receta no se encuentra en nuestra lista.");
        }

        return "detalleReceta";
    }
}