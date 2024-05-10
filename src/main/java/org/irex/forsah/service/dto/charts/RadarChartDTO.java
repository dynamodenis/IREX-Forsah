package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.List;

public class RadarChartDTO implements Serializable {
    private String title;
    private RadarSeries series;
    private List<RadarIndicator> indicators;


    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public RadarSeries getSeries() {
        return series;
    }

    public void setSeries(RadarSeries series) {
        this.series = series;
    }

    public List<RadarIndicator> getIndicators() {
        return indicators;
    }

    public void setIndicators(List<RadarIndicator> indicators) {
        this.indicators = indicators;
    }
}



