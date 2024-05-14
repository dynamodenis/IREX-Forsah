package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

public class RadarLegend implements Serializable {
    private Set<String> data = new HashSet<>();

    public RadarLegend() {
    }

    public RadarLegend(Set<String> data) {
        this.data = data;
    }

    public Set<String> getData() {
        return data;
    }

}
