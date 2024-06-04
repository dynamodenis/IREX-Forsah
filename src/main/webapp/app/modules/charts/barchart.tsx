import React, {useState, useEffect, useRef} from 'react';
import ReactECharts from 'echarts-for-react';
import {getBarData} from "app/modules/charts/bar-chart-reducer";
import {useAppDispatch, useAppSelector} from "app/config/store";
import Filter from "app/shared/filter/filter-component";
import {getRadarData} from "app/modules/charts/radar-chart-reducer";
import {Spinner} from 'reactstrap';

const barchart = () => {
  const [option, setOption] = useState(null);
  const echartsRef = useRef(null);
  const dispatch = useAppDispatch();

  const barChart = useAppSelector((state) => state.barChartSlice.barChartData)
  const institutions = useAppSelector((state) => state.filterSlice.institutions);
  const years = useAppSelector((state) => state.filterSlice.years);
  const loading = useAppSelector((state) => state.barChartSlice.loading);

  const extractDataValues = (series: any[]): any[] => {
    let groupedData: any = {};

    series.forEach(item => {
      if (Array.isArray(item.data)) {
        item.data.forEach((dataPoint: any) => {
          if (Array.isArray(dataPoint.value)) {
            dataPoint.value.forEach(value => {
              if (value !== null && value !== undefined && !isNaN(value)) {
                if (!groupedData[item.name]) {
                  groupedData[item.name] = [];
                }
                groupedData[item.name].push(Number(value));
              }
            });
          }
        });
      }
    });

    return Object.keys(groupedData).map(key => {
      return {
        name: key,
        type: 'bar',
        data: groupedData[key]
      };
    });
  };

  const [barFilterState, setBarFilterState] = useState({
    selectedInstitutions: [],
    selectedYears: [],
    institutions,
    years
  });

  useEffect(() => {
    dispatch(getRadarData({selectedInstitutions: [], selectedYears: []}));
  }, [dispatch]);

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
    if (barChart) {
      const seriesDataValues = extractDataValues(barChart.series);
      const initialOption = {
        title: {
          text: ''
        },
        tooltip: {
          type: 'value'
        },
        xAxis: {
          data: barChart.xAxis.data ? barChart.xAxis.data : [],
          axisLabel: {
            interval: 0
          },
          axisTick: {show: false},
        },
        yAxis: {},
        legend: {
          data: seriesDataValues.map(series => series.name)
        },
        toolbox: {
          show: true,
          orient: 'vertical',
          left: 'right',
          top: 'center',
          feature: {
            mark: {show: true},
            dataView: {show: true, readOnly: false},
            saveAsImage: {show: true}
          }
        },
        series: seriesDataValues
      };
      console.log('Initial Option:', initialOption); // Debug line
      setOption(initialOption);
    }
  }, [barChart]);

  const colors = ['#ff7f50', '#87cefa', '#da70d6', '#32cd32', '#6495ed', '#ff69b4', '#ba55d3', '#cd5c5c', '#ffa500', '#40e0d0'];
  useEffect(() => {
    if (echartsRef.current) {
      const instance = echartsRef.current.getEchartsInstance();
      instance.on('click', function (params) {
        console.log('Clicked series:', params.seriesName); // Debug line
        const drillDownData = barChart.drillDowns

        const drillDown = drillDownData.find(drill => drill.series[0].name === params.seriesName);
        if (drillDown) {
          setOption(prevOption => ({
            ...prevOption,
            title: {text: drillDown.series[0].name},
            xAxis: {
              data: drillDown.xAxis.data,
              axisLabel: {
                interval: 0,
                rotate: 45, // Optional: Use this if labels are long and overlapping
                formatter: function (value: string) {
                  return value.length > 10 ? value.slice(0, 10) + '...' : value;
                }
              }
            },
            series: [
              {
                name: drillDown.series[0].name,
                type: 'bar',
                data: drillDown.series[0].data[0].value,
                itemStyle: {
                  color: (params: any) => colors[params.dataIndex % colors.length]
                }
              }
            ]
          }));
        }
      });
    }
  }, [echartsRef.current, option]);
  return option ? (
    <div>
      <div style={{marginBottom: '20px'}}>
        <Filter filterState={barFilterState} handleFilterChange={handleBarFilterChange}/>
        <br/>
      </div>
      <div style={{display: 'flex', justifyContent: 'center', alignItems: 'center', height: '500px', width: '80%'}}>
        {loading ? (
          <Spinner style={{width: '3rem', height: '3rem'}}/>
        ) : (
          <ReactECharts
            ref={echartsRef}
            option={option}
            notMerge={true}
            style={{height: '500px', width: '80%'}}
            key={Math.random()}
          />
        )}
      </div>
    </div>
  ) : null;
}
export default barchart;
