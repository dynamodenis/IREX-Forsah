package org.irex.forsah.service.dto.charts;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class RadarData {
    private List<Integer> values = new ArrayList<>();
    private List<String> names = new ArrayList<>();

    public List<Integer> getValues() {
        return Optional.ofNullable(values).orElse(new ArrayList<>());
    }

    public void setValues(List<Integer> values) {
        this.values = values;
    }

    public List<String> getNames() {
        return Optional.ofNullable(names).orElse(new ArrayList<>());
    }

    public void setNames(List<String> names) {
        this.names = names;
    }
}

