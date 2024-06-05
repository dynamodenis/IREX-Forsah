package org.irex.forsah.web.rest;

import org.irex.forsah.service.TableDataVisualizationService;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.tables_visualizations.ScoringMatrixDTO;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/data-visualization/table")
@Transactional
public class TableDataVisualizationResource {

    private final TableDataVisualizationService tableDataVisualizationService;

    public TableDataVisualizationResource(TableDataVisualizationService tableDataVisualizationService) {
        this.tableDataVisualizationService = tableDataVisualizationService;
    }

    @PostMapping("/scoring-matrix")
    public ScoringMatrixDTO scoringMatix(@RequestBody ForsahFilter filter) {
        return tableDataVisualizationService.findScoringMatrix(filter.getSelectedInstitutions().get(0), filter.getSelectedYears());
    }
}
