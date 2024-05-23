import React, {useEffect} from 'react';
import {useAppSelector, useAppDispatch} from "app/config/store";
import Barchart from "app/modules/charts/barchart";
import Radar from "app/modules/charts/radarchart";
import {getRadarData} from "app/modules/usersHome/viusalizations-reducer";
import Filter from "app/shared/filter/filter-component";


const Visualization = () => {
  const dispatch = useAppDispatch();
  const series = useAppSelector(state => state.chartsSlice.radarData.series);
  const indicators = useAppSelector(state => state.chartsSlice.radarData.indicators);
  const legendData = useAppSelector(state => state.chartsSlice.radarData.legend);
  const title = useAppSelector(state => state.chartsSlice.radarData.title);
  const filterState = useAppSelector((state) => state.filterSlice);

  useEffect(() => {
    const selectedInstitutions = filterState.selectedInstitutions;
    const selectedYears = filterState.selectedYears;
    dispatch(getRadarData({selectedInstitutions, selectedYears}));
  }, [dispatch, filterState.selectedInstitutions, filterState.selectedYears]);


  const handleFilterChange = (filter: {
    selectedInstitutions: number[]; selectedYears: number[]
  }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      debugger;
      dispatch(getRadarData(filter));
    } else {
      console.log("Institutions and years cannot be empty ");
    }
  }

  return (
    <div>
      <div>
        <Filter onFilterChange={handleFilterChange}/>
      </div>
      <div>
        {series && <Radar
          title={title}
          indicators={indicators}
          legend={legendData}
          series={series}/>}
      </div>
      <div>
        <Barchart/>
      </div>
    </div>
  );
};

export default Visualization;
