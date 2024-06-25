package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

public class ChartLegend implements Serializable {
    private Set<String> data = new HashSet<>();

    public ChartLegend() {
    }

    public ChartLegend(Set<String> data) {
        this.data = data;
    }

    public Set<String> getData() {
        return data;
    }

}
