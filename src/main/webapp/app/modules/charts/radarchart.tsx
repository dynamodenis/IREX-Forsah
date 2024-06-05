import React, {useEffect, useState} from 'react';
import ReactEcharts from 'echarts-for-react';
import Filter from "app/shared/filter/filter-component";
import {getRadarData} from "./radar-chart-reducer";
import {Spinner} from 'reactstrap';
import {useAppDispatch, useAppSelector} from "app/config/store";
import colors from "app/shared/util/colors-utils";

const RadarChart: React.FC = () => {
  const filterState = useAppSelector((state) => state.filterSlice);
  const dispatch = useAppDispatch();
  const title = useAppSelector((state) => state.radarChartsSlice.radarData.title);
  const legend = useAppSelector((state) => state.radarChartsSlice.radarData.legend);
  const indicators = useAppSelector((state) => state.radarChartsSlice.radarData.indicators);
  const series = useAppSelector((state) => state.radarChartsSlice.radarData.series);
  const loading = useAppSelector((state) => state.radarChartsSlice.loading);

  const institutions = useAppSelector((state) => state.filterSlice.institutions);
  const years = useAppSelector((state) => state.filterSlice.years);
  const selectedInstitutions = useAppSelector((state) => state.filterSlice.selectedInstitutions);
  const selectedYears = useAppSelector((state) => state.filterSlice.selectedYears);


  useEffect(() => {
    const newRadarFilterState = {
      ...radarFilterState,
      selectedInstitutions: selectedInstitutions,
      selectedYears: selectedYears,
    };
    handleRadarFilterChange(newRadarFilterState);
  }, [selectedInstitutions, selectedYears]);

  const [radarFilterState, setRadarFilterState] = useState({
    selectedInstitutions: selectedInstitutions,
    selectedYears: selectedYears,
    institutions,
    years
  });

  useEffect(() => {
    setRadarFilterState(prevState => ({
      ...prevState,
      institutions,
      years,
      selectedInstitutions,
      selectedYears
    }));
  }, [institutions, years, selectedYears, selectedInstitutions]);

  const handleRadarFilterChange = (filter: {
    selectedInstitutions: number[]; selectedYears: number[]
  }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      dispatch(getRadarData(filter));
      setRadarFilterState({
        ...filter,
        institutions: radarFilterState.institutions,
        years: radarFilterState.years,
        selectedInstitutions: filter.selectedInstitutions,
        selectedYears: filter.selectedYears
      });
    } else {
      console.log("Institutions and years cannot be empty ");
    }
  }


  const option = {
    title: {
      text: title ? title : '',
    },
    tooltip: {
      trigger: 'item'
    },
    legend: {
      data: legend && legend.data ? legend.data : [],
    },
    toolbox: {
      show: true,
      orient: 'horizontal',
      left: 'right',
      top: 'top',
      feature: {
        mark: {show: true},
        dataView: {show: true, readOnly: false},
        saveAsImage: {show: true}
      }
    },
    radar: {
      indicator: indicators,
    },
    series: series ? series.map((seriesItem: any, index: number) => ({
      ...seriesItem,
      itemStyle: {
        color: colors[index % colors.length]
      }
    })) : []
  };

  return (
    <div>
      <div>
        <Filter handleFilterChange={handleRadarFilterChange} filterState={radarFilterState}/>
      </div>
      <div style={{display: 'flex', justifyContent: 'center', alignItems: 'center', height: '600px', width: '100%'}}>
        {loading ? (
          <Spinner style={{width: '3rem', height: '3rem'}}/>
        ) : (
          <ReactEcharts option={option} style={{height: '500px', width: '80%'}}/>
        )}
      </div>
    </div>
  );
}

export default RadarChart;
