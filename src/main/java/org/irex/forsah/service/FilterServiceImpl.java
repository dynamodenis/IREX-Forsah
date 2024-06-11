package org.irex.forsah.service;

import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.interfaces.FilterService;
import org.springframework.stereotype.Service;

import java.time.Year;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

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
    public ForsahFilter getFilterByUser(final String userLogin, final boolean useDefaults) {
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(userLogin);

        ForsahFilter filter = new ForsahFilter();
        List<Institution> institutionsByUSer = institutionRepository.findByUser(userOptional.orElseThrow().getId());
        filter.setInstitutions(institutionsByUSer);
        List<Integer> firstSixInstitutionIds = institutionsByUSer.stream()
            .map(Institution::getId)
            .mapToInt(Long::intValue)
            .limit(6)
            .boxed()
            .collect(Collectors.toList());
        int currentYear = Year.now().getValue();
        if (useDefaults) {
            filter.setSelectedInstitutions(firstSixInstitutionIds);
            filter.setSelectedYears(List.of(currentYear));
        }
        filter.setYears(surveyToDoRepository.getAvailableYears());
        return filter;
    }

    @Override
    public List<Integer> getAvailableYearsByInstitution(Long institutionId) {
        return surveyToDoRepository.getAvailableYearsByInstitution(institutionId);
    }
}
