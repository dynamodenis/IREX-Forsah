package org.irex.forsah.service;

import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.interfaces.FilterService;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class FilterServiceImpl implements FilterService {
    final UserService userService;
    final InstitutionRepository institutionRepository;
    final SurveyToDoRepository surveyToDoRepository;

    public FilterServiceImpl(UserService userService, InstitutionRepository institutionRepository, SurveyToDoRepository surveyToDoRepository) {
        this.userService = userService;
        this.institutionRepository = institutionRepository;
        this.surveyToDoRepository = surveyToDoRepository;
    }

    @Override
    public ForsahFilter getFilterByUser(final String userLogin) {
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(userLogin);

        ForsahFilter filter = new ForsahFilter();
        filter.setInstitutions(institutionRepository.findByUser(userOptional.orElseThrow().getId()));
        filter.setYears(surveyToDoRepository.getAvailableYears());
        return filter;
    }
}
