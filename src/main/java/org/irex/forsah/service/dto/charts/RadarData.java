package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.LinkedHashSet;
import java.util.Objects;
import java.util.Set;

public class RadarData implements Serializable {
    private Set<Integer> value = new LinkedHashSet<>();
    private String name;

    public RadarData() {
    }

    public RadarData(Set<Integer> values, String name) {
        this.value = values;
        this.name = name;
    }

    public Set<Integer> getValue() {
        return value;
    }

    public void setValue(Set<Integer> value) {
        this.value = value;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        RadarData that = (RadarData) o;
        return Objects.equals(name, that.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(name);
    }
}

