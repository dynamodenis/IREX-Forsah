import React, { useEffect } from 'react';
import {useAppSelector, useAppDispatch} from "app/config/store";
import Barchart from "app/modules/charts/barchart";
import Radar from "app/modules/charts/radarchart";
import { getRadarData } from "app/modules/usersHome/viusalizations-reducer";
import Filter from "app/shared/filter/filter-component";
import {IInstitution} from "app/shared/model/institution.model";

const Visualization = () => {
  const dispatch = useAppDispatch();
  const series = useAppSelector(state => state.chartsSlice.radarData.series);
  const indicators = useAppSelector(state => state.chartsSlice.radarData.indicators);
  const legendData = useAppSelector(state => state.chartsSlice.radarData.legend);
  const title = useAppSelector(state => state.chartsSlice.radarData.title);
  const user = useAppSelector(state => state.authentication.account);
  useEffect(() => {
    dispatch(getRadarData(user.login));
  }, [dispatch]);

  const handleFilterChange = (filter: { institution: IInstitution[]; years: number[] }) => {
    console.log(filter);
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
          
        </div>
      </div>
    );
  };

  export default Visualization;
