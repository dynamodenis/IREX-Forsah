package org.irex.forsah.service.dto;

import java.util.List;

public class RadarData {
    private List<Integer> value;
    private String name;

    public List<Integer> getValue() {
        return value;
    }

    public void setValue(List<Integer> value) {
        this.value = value;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}

