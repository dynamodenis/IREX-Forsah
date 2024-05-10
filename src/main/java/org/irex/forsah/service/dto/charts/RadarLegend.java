package org.irex.forsah.service.dto.charts;

import java.util.ArrayList;
import java.util.List;

public class RadarLegend {
    private List<String> data = new ArrayList<>();

    public RadarLegend(List<String> data) {
        this.data = data;
    }

    public List<String> getData() {
        return data;
    }

    public void setData(List<String> data) {
        this.data = data;
    }
}
