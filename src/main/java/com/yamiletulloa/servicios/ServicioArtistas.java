package com.yamiletulloa.servicios;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.yamiletulloa.modelos.Artista;
import com.yamiletulloa.repositorios.RepositorioArtistas;

@Service
public class ServicioArtistas {
    @Autowired
    private RepositorioArtistas repositorioArtistas;
     // Obtener todos los artistas
    public List<Artista> obtenerTodosLosArtistas() {
        return repositorioArtistas.findAll();
    }
    
    // Obtener artista por ID
    public Artista obtenerArtistaPorId(Long id) {
        Optional<Artista> artista = repositorioArtistas.findById(id);
        return artista.orElse(null);
    }
    
    // Agregar artista
    public Artista agregarArtista(Artista artista) {
        return repositorioArtistas.save(artista);
    }
}
