package org.irex.forsah.web.rest;

import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.interfaces.FilterService;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping ("/api/filter")
public class ForsahFilterResource {
    final FilterService filterService;

    public ForsahFilterResource(FilterService filterService) {
        this.filterService = filterService;
    }

    @PostMapping("/all-by-user")
    public ForsahFilter getAll(@RequestBody String userLogin) {
        return filterService.getFilterByUser(userLogin);
    }
}
