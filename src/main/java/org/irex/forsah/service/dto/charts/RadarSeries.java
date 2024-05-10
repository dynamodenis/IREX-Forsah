package org.irex.forsah.service.dto.charts;

public class RadarSeries {
    private String name;
    private String type;
    private RadarData data;
    private RadarLegend legend = new RadarLegend();

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public RadarData getData() {
        return data;
    }

    public void setData(RadarData data) {
        this.data = data;
    }

    public RadarLegend getLegend() {
        return legend;
    }

    public void setLegend(RadarLegend legend) {
        this.legend = legend;
    }
}


