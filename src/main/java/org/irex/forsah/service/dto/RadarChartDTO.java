package org.irex.forsah.service.dto;

import java.io.Serializable;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class RadarChartDTO implements Serializable {
    private String title;
    private List<String> legend;
    private Map<String, Integer> radar;
    private List<RadarSeries> series;
    private List<RadarIndicator> indicators;


    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public List<String> getLegend() {
        return legend;
    }

    public void setLegend(List<String> legend) {
        this.legend = legend;
    }

    public Map<String, Integer> getRadar() {
        return radar;
    }

    public void setRadar(Map<String, Integer> radar) {
        this.radar = radar;
    }

    public List<RadarSeries> getSeries() {
        return series;
    }

    public void setSeries(List<RadarSeries> series) {
        this.series = series;
    }

    public List<RadarIndicator> getIndicators() {
        return indicators;
    }

    public void setIndicators(List<RadarIndicator> indicators) {
        this.indicators = indicators;
    }
}



