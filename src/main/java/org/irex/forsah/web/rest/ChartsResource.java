package org.irex.forsah.web.rest;

import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.charts.BarChartDTO;
import org.irex.forsah.service.dto.charts.RadarChartDTO;
import org.irex.forsah.service.interfaces.ChartsService;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/charts")
@Transactional
public class ChartsResource {

    private final ChartsService chartsService;

    public ChartsResource(ChartsService chartsService) {
        this.chartsService = chartsService;
    }

    @PostMapping("/radar")
    public RadarChartDTO postRadarChart(@RequestBody ForsahFilter filter) {
        return chartsService.getRadarChart(filter);
    }

    @PostMapping("/barchart")
    public BarChartDTO postBarChart(@RequestBody ForsahFilter filter) {
        return chartsService.getBarChart(filter);
    }

}
