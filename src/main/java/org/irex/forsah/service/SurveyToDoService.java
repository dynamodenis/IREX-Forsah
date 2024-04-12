package org.irex.forsah.service;


import java.util.List;

import org.irex.forsah.constants.SurveyToDoStatusConstants;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;  

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;

/**
 * Service for handling SurveyToDos.
 */
@Service
public class SurveyToDoService {


    public static final String KOBO_PARAM_TODO_ID = "_todoId";
    public static final String KOBO_PARAM_LOCATOR_ID = "_locatorId";
    public static final String KOBO_PARAM_USER = "_appUser";

    private final Logger log = LoggerFactory.getLogger(SurveyToDoService.class);
    
    private final SurveyToDoRepository surveyToDoRepository;

    public SurveyToDoService(SurveyToDoRepository surveyToDoRepository) {
        this.surveyToDoRepository = surveyToDoRepository;
    }

    //public SurveyToDoService() {}

    @PersistenceContext
    private EntityManager entityManager;

    public int generateNewLocatorId() {
        Query query = entityManager.createNativeQuery("SELECT nextval('survey_todo_locator_id_seq')");
        return ((Number) query.getSingleResult()).intValue();
    }

    public List<String> getAllStates() {
        return SurveyToDoStatusConstants.ALL_STATES;
    }

    public String buildLink(SurveyToDo pSurveyToDo) {        
        String entityLink = pSurveyToDo.getSurvey().getPublicLink() 
            + "/?&d["+KOBO_PARAM_LOCATOR_ID+"]=" + pSurveyToDo.getLocatorId()
            + "&d["+KOBO_PARAM_TODO_ID+"]=" + pSurveyToDo.getId();

            return entityLink;
    }

    public String addUserToLink(String pLink, Long pIdUser) {
        return pLink + "&d["+KOBO_PARAM_USER+"]=" + pIdUser;
    }


}
