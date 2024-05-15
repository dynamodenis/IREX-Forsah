import React, { useEffect } from 'react';
import {useAppSelector, useAppDispatch} from "app/config/store";
import Barchart from "app/modules/charts/barchart";
import Radar from "app/modules/charts/radarchart";
import { getRadarData } from "app/modules/usersHome/viusalizations-reducer";

const Visualization = () => {
  const dispatch = useAppDispatch();
  const series = useAppSelector(state => state.chartsSlice.radarData.series);
  const indicators = useAppSelector(state => state.chartsSlice.radarData.indicators);
  const legendData = useAppSelector(state => state.chartsSlice.radarData.legend);
  const title = useAppSelector(state => state.chartsSlice.radarData.title);
  useEffect(() => {
    dispatch(getRadarData());
  }, [dispatch]);

  return (
    <div>
      <div>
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
  )
};

export default Visualization;
