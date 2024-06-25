package org.irex.forsah.service.interfaces;

import java.util.List;

import org.irex.forsah.service.dto.ForsahFilter;

public interface FilterService {
    ForsahFilter getFilterByUser(String userLogin, boolean useDefaults);

    List<Integer> getAvailableYearsByInstitution(Long institutionId);


}
