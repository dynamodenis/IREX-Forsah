package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class BarChartDTO implements Serializable {

    private xAxis xAxis;

    private List<Series> series = new ArrayList<>();

    public BarChartDTO() {
    }

    public BarChartDTO(xAxis xAxis, List<Series> series) {
        this.xAxis = xAxis;
        this.series = series;
    }

    public xAxis getxAxis() {
        return xAxis;
    }

    public void setxAxis(xAxis xAxis) {
        this.xAxis = xAxis;
    }

    public List<Series> getSeries() {
        return series;
    }

    public void setSeries(List<Series> series) {
        this.series = series;
    }

}
