package org.irex.forsah.repository.projections;
/**
 * InstitutionItemListProjection interface
 * author: drossi
 */

public interface InstitutionItemListProjection {
    Long getId();
    void setd(Long id);

    String getName();
    void setName(String name);

    String getAcronym();
    void setAcronym(String acronym);

    String getComment();
    void setComment(String comment);

    byte[] getLogo();
    void setLogo(byte[] logo);

    String getRegionName();
    void setRegionName(String regionName);

    String getGovernorateName();
    void setGovernorateName(String governorateName);
}
