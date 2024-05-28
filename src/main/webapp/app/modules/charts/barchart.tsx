import React, {useState, useEffect, useRef} from 'react';
import ReactECharts from 'echarts-for-react';
import {getBarData} from "app/modules/charts/bar-chart-reducer";
import {useAppDispatch, useAppSelector} from "app/config/store";
import Filter from "app/shared/filter/filter-component";

const barchart = () => {
  const [option, setOption] = useState(null);
  const echartsRef = useRef(null);
  const dispatch = useAppDispatch();

  const series = useAppSelector((state) => state.barChartSlice.series)
  debugger;
  console.log('series:', series);
  const institutions = useAppSelector((state) => state.filterSlice.institutions);
  const years = useAppSelector((state) => state.filterSlice.years);

  const [barFilterState, setBarFilterState] = useState({
    selectedInstitutions: [],
    selectedYears: [],
    institutions,
    years
  });

  useEffect(() => {
  setBarFilterState(prevState => ({
    ...prevState,
    institutions,
    years
  }));
}, [institutions, years]);

  const handleBarFilterChange = (filter: {
    selectedInstitutions: number[]; selectedYears: number[]
  }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      dispatch(getBarData(filter));
      setBarFilterState({
        ...filter,
        institutions: barFilterState.institutions,
        years: barFilterState.years
      });
    } else {
      console.log("Institutions and years cannot be empty ");
    }
  }


  useEffect(() => {
    const initialOption = {
      title: {
        text: 'Bar Chart'
      },
      tooltip: {},
      xAxis: {
        data: ['2012', '2013', '2014', '2015', '2016']
      },
      yAxis: {},
      series: [
        {
          name: 'Forest',
          type: 'bar',
          data: [120, 132, 101, 134, 190]
        },
        {
          name: 'Steppe',
          type: 'bar',
          data: [220, 182, 191, 234, 290]
        },
        {
          name: 'Desert',
          type: 'bar',
          data: [150, 232, 201, 154, 190]
        },
        {
          name: 'Wetland',
          type: 'bar',
          data: [98, 77, 101, 99, 40]
        }
      ]
    };

    setOption(initialOption);
  }, []);

  useEffect(() => {
    console.log('Updated option:', option);
  }, [option]);

  useEffect(() => {
    if (echartsRef.current) {
      const instance = echartsRef.current.getEchartsInstance();
      instance.on('click', function (params) {
        console.log('Clicked series:', params.seriesName); // Debug line

        if (params.seriesName === 'Forest') {
          setOption(prevOption => ({
            ...prevOption,
            title: {text: 'Forest'},
            xAxis: {data: [...['2012', '2013', '2014', '2015', '2016']]},
            series: [
              {
                name: 'Forest Detail',
                type: 'bar',
                data: [...[120, 132, 101, 134, 190]]
              }
            ]
          }));
        }

        console.log('Option after click:', option); // Debug line
      });
    }
  }, [echartsRef.current, option]);

  return option ? (
    <div>
      <div style={{marginBottom: '20px'}}>
        <Filter filterState={barFilterState} handleFilterChange={handleBarFilterChange} />
      </div>
      <div>
        <ReactECharts
          ref={echartsRef}
          option={option}
          notMerge={true}
          style={{height: '500px', width: '800px'}}
        />
      </div>
    </div>
  ) : null;
}

export default barchart;
