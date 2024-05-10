package org.irex.forsah.service.interfaces;

import org.irex.forsah.service.dto.charts.RadarChartDTO;

public interface ChartsService {

    RadarChartDTO getRadarChart(String username);
}
