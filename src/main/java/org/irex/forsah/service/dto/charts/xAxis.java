package org.irex.forsah.service.dto.charts;

import java.util.HashSet;
import java.util.Set;

public class xAxis {
    private  String type;
    private Set<String> data = new HashSet<>();

    public xAxis(String type, Set<String> data) {
        this.type = type;
        this.data = data;
    }

    public xAxis() {

    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public void setData(Set<String> data) {
        this.data = data;
    }

    public Set<String> getData() {
        return data;
    }


}
