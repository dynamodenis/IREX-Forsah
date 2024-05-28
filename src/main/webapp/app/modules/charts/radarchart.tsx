import React, {useEffect, useState} from 'react';
import ReactEcharts from 'echarts-for-react';
import Filter from "app/shared/filter/filter-component";
import {getRadarData} from "./radar-chart-reducer";
import {Spinner} from 'reactstrap';
import {useAppDispatch, useAppSelector} from "app/config/store";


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

  const [radarFilterState, setRadarFilterState] = useState({
    selectedInstitutions: [],
    selectedYears: [],
    institutions,
    years
  });

  useEffect(() => {
    dispatch(getRadarData({selectedInstitutions: [], selectedYears: []}));
  }, [dispatch]);

  useEffect(() => {
    const selectedInstitutions = filterState.selectedInstitutions;
    const selectedYears = filterState.selectedYears;
    dispatch(getRadarData({selectedInstitutions, selectedYears}));
  }, [dispatch, filterState.selectedInstitutions, filterState.selectedYears]);


  useEffect(() => {
    setRadarFilterState(prevState => ({
      ...prevState,
      institutions,
      years
    }));
  }, [institutions, years]);

  const handleRadarFilterChange = (filter: {
    selectedInstitutions: number[]; selectedYears: number[]
  }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      dispatch(getRadarData(filter));
      setRadarFilterState({
        ...filter,
        institutions: radarFilterState.institutions,
        years: radarFilterState.years
      });
    } else {
      console.log("Institutions and years cannot be empty ");
    }
  }


  const option = {
    title: {
      text: title ? title : 'Radar Chart',
    },
    tooltip: {
      trigger: 'item'
    },
    legend: {
      data: legend && legend.data ? legend.data : [],
      inactiveColor: '#777'
    },
    toolbox: {
      show: true,
      orient: 'vertical',
      left: 'right',
      top: 'center',
      feature: {
        mark: {show: true},
        saveAsImage: {show: true}
      }
    },
    radar: {
      indicator: indicators,
    },
    series: series ? series : []
  };
  return (
    <div>
      <div style={{marginBottom: '20px'}}>
        <Filter handleFilterChange={handleRadarFilterChange} filterState={radarFilterState}/>
      </div>
      <div style={{display: 'flex', height: '100%'}}>
        {loading ? (
          <Spinner style={{width: '3rem', height: '3rem'}}/>
        ) : (
          <ReactEcharts option={option} style={{height: '500px', width: '800px'}}/>
        )}
      </div>
    </div>
  );
}

export default RadarChart;
