import React, {useEffect} from 'react';
import ReactEcharts from 'echarts-for-react';
import Filter from "app/shared/filter/filter-component";
import {getRadarData} from "./radar-chart-reducer";
import { Spinner } from 'reactstrap';
import {useAppDispatch, useAppSelector} from "app/config/store";


const RadarChart: React.FC = () => {
  const filterState = useAppSelector((state) => state.filterSlice);
  const dispatch = useAppDispatch();
  const title = useAppSelector((state) => state.radarChartsSlice.radarData.title);
  const legend = useAppSelector((state) => state.radarChartsSlice.radarData.legend);
  const indicators = useAppSelector((state) => state.radarChartsSlice.radarData.indicators);
  const series = useAppSelector((state) => state.radarChartsSlice.radarData.series);
  const loading = useAppSelector((state) => state.radarChartsSlice.loading);

  useEffect(() => {
    dispatch(getRadarData({selectedInstitutions: [], selectedYears: []}));
  }, [dispatch]);

  useEffect(() => {
    const selectedInstitutions = filterState.selectedInstitutions;
    const selectedYears = filterState.selectedYears;
    dispatch(getRadarData({selectedInstitutions, selectedYears}));
  }, [dispatch, filterState.selectedInstitutions, filterState.selectedYears]);


  const handleFilterChange = (filter: {
    selectedInstitutions: number[]; selectedYears: number[]
  }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      dispatch(getRadarData(filter));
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
    <div style={{ marginBottom: '20px' }}>
      <Filter onFilterChange={handleFilterChange}/>
    </div>
    <div style={{ display: 'flex', justifyContent: 'center', height: '100%', border: '1px solid #eeeeee' }}>
      {loading ? (
        <Spinner style={{ width: '3rem', height: '3rem' }} />
      ) : (
        <ReactEcharts option={option} style={{ height: '500px', width: '800px' }} />
      )}
    </div>
  </div>
);
}

export default RadarChart;
