package org.irex.forsah.web.rest;

import java.util.List;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.interfaces.FilterService;
import org.irex.forsah.web.rest.util.FilterRequest;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;


@RestController
@RequestMapping("/api/filter")
public class ForsahFilterResource {
    final FilterService filterService;

    public ForsahFilterResource(FilterService filterService) {
        this.filterService = filterService;
    }

    @PostMapping("/all-by-user")
    public ForsahFilter getAll(@RequestBody FilterRequest filterRequest) {
        return filterService.getFilterByUser(filterRequest.getUserLogin(), filterRequest.isUseDefaults());
    }

    @GetMapping("/available-years-by-institution/{id}")
    public List<Integer> getMethodName(@PathVariable(value = "id") Long id) {
        return filterService.getAvailableYearsByInstitution(id);
    }
    
}

