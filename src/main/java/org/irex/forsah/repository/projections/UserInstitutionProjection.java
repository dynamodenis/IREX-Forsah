package org.irex.forsah.repository.projections;
/**
 * UserInstitutionProjection interface
 * author: drossi
 */

public interface UserInstitutionProjection {
    Long getId();
    void setd(Long id);

    String getLogin();
    void setLogin(String login);

    String getFirstName();
    void setFirstName(String firstName);

    String getLastName();
    void setLastName(String lastName);

    String getEmail();
    void setEmail(String email);

    Long getInstitutionId();
    void setInstitutionId(Long institutionId);    
}
