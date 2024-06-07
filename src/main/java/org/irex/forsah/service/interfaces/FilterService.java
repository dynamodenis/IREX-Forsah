package org.irex.forsah.service.interfaces;

import org.irex.forsah.service.dto.ForsahFilter;

public interface FilterService {
    ForsahFilter getFilterByUser(String userLogin, boolean useDefaults);
}
