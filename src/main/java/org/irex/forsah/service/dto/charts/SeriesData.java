package org.irex.forsah.service.dto.charts;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

public class SeriesData implements Serializable {
    private ArrayList<Integer> value = new ArrayList<>();
    private String name;
    private Integer size;

    public SeriesData() {
    }

    public SeriesData(int capacity) {
    this.value = new ArrayList<>();
    this.value.ensureCapacity(capacity);
    this.size = capacity;
    for (int i = 0; i < size; i++) {
        this.value.add(0);
    }
}
    public SeriesData(ArrayList<Integer> values, String name) {
        this.value = values;
        this.name = name;
    }

    public List<Integer> getValue() {
        return value;
    }

    public void setValue(ArrayList<Integer> value) {
        this.value = value;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void updateValue(int index, int value) {
        this.value.set(index, value);
    }

    public void updateValueForRadar(String name, Integer value) {

        String[] parts = name.split("\\.");
        int index = 0;
        int firstNumber = Integer.parseInt(parts[0]);
        int secondNumber = Integer.parseInt(parts[1]);
        if (firstNumber == 1) {
            index = secondNumber - 1;
        } else if (firstNumber == 2) {
            index = 2 + secondNumber;
        } else if (firstNumber == 3) {
            index = 4 + secondNumber;
        } else if (firstNumber == 4) {
            index = 6 + secondNumber;
        } else if (firstNumber == 5) {
            index = 7 + secondNumber;
        }
        if (index >= 0 && index < size) {
            this.value.set(index, value);
        } else {
            throw new IndexOutOfBoundsException("Index: " + index + ", Size: " + this.value.size());
        }
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        SeriesData that = (SeriesData) o;
        return Objects.equals(name, that.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(name);
    }
}
