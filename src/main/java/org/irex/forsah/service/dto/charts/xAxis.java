package org.irex.forsah.service.dto.charts;

import java.util.*;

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

    public Set<String> getData() {
        return data;
    }

    public void setData(Set<String> data) {
        this.data = data;
    }

    public void sortData() {
        List<String> sortedData = new ArrayList<>(data);
        sortedData.sort(Comparator.comparing(s -> Integer.parseInt(s.split(":")[0].split(" ")[1])));
        data = new LinkedHashSet<>(sortedData);
    }
}
