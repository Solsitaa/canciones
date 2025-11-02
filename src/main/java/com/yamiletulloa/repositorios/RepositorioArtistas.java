package com.yamiletulloa.repositorios;

import java.util.List;

import org.springframework.stereotype.Repository;

@Repository
public interface RepositorioArtistas extends CrudRepository<Artista, Long> {
    List<Artista> findAll();
}
