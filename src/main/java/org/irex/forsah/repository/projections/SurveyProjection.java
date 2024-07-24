package org.irex.forsah.repository.projections;
/**
 * SurveyItemList interface
 * author: drossi
 */

public interface SurveyProjection {
    Long getId();
    void setd(Long id);

    String getName();
    void setName(String name);

    String getType();
    void setType(String type);

    Integer getSectionNumber();
    void setSectionNumber(Integer sectionNumber);

    boolean isActivated();
    void setActivated(boolean activated);

    String getPublicLink();
    void setPublicLink(String publicLink);

    String getIdCode();
    void setIdCode(String idCode);

    Long getInstitutionId();
    void setInstitutionId(Long institutionId);

    String getInstitutionName();
    void setInstitutionName(String institutionName);

    String getInstitutionAcronym();
    void setInstitutionAcronym(String institutionAcronym); 
}
