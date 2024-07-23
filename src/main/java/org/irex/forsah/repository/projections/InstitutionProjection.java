package org.irex.forsah.repository.projections;

public interface InstitutionProjection {
    String getName();
    void setName(String name);

    Long getId();
    void setId(Long id);

    String getAcronym();
    void setAcronym(String acronym);
}