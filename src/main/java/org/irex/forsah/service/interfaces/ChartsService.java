package org.irex.forsah.service.interfaces;

import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.charts.BarChartDTO;
import org.irex.forsah.service.dto.charts.RadarChartDTO;

public interface ChartsService {

    RadarChartDTO getRadarChart(ForsahFilter filter);

    BarChartDTO getBarChart(ForsahFilter filter);
}
