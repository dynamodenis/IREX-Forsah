package org.irex.forsah.service.dto.charts;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

public class RadarChartDTO implements Serializable {
    private String title;
    private Set<RadarSeries> series = new HashSet<>();
    private Set<RadarIndicator> indicators;
    private ChartLegend legend;


    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public Set<RadarSeries> getSeries() {
        return series;
    }

    public void setSeries(Set<RadarSeries> series) {
        this.series = series;
    }

    public Set<RadarIndicator> getIndicators() {
        return indicators;
    }

    public void setIndicators(Set<RadarIndicator> indicators) {
        this.indicators = indicators;
    }

    public ChartLegend getLegend() {
        return legend;
    }

    public void setLegend(ChartLegend legend) {
        this.legend = legend;
    }
}



