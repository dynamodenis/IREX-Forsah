package org.irex.forsah.web.rest;

import java.util.List;

import org.irex.forsah.service.TableDataVisualizationService;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.tables_visualizations.ScoringMatrixDTO;
import org.irex.forsah.service.dto.tables_visualizations.TableBandingCriteriaDTO;
import org.irex.forsah.service.dto.tables_visualizations.TableReviewTemplateDTO;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.GetMapping;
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

    @GetMapping("/review-template")
    public List<TableReviewTemplateDTO> reviewTemplate() {
        return tableDataVisualizationService.findReviewTable();
    }

    @GetMapping("/banding-criteria")
    public List<TableBandingCriteriaDTO> bandingCriteria() {
        return tableDataVisualizationService.findBandingCriteria();
    }
}
