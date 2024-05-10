package org.irex.forsah.service.dto.charts;

public class RadarIndicator {
    private String name;
    private int max;

    public RadarIndicator() {
    }

    public RadarIndicator(String name, int max) {
        this.name = name;
        this.max = max;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getMax() {
        return max;
    }

    public void setMax(int max) {
        this.max = max;
    }
}
