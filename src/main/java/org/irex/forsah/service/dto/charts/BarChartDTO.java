package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class BarChartDTO implements Serializable {

    private xAxis xAxis;

    private List<Series> series = new ArrayList<>();

    private Set<BarChartDrillDown> drillDowns = new HashSet<>();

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

    public Set<BarChartDrillDown> getDrillDowns() {
        return drillDowns;
    }

    public void setDrillDowns(Set<BarChartDrillDown> drillDowns) {
        this.drillDowns = drillDowns;
    }



}
