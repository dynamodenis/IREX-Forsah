import React from 'react';
import ReactEcharts from 'echarts-for-react';

interface RadarChartProps {
  indicators: { name: string; max: number }[];
  series: { name: string; type: string; data: { value: number[]; name: string }[] }[];
  legend: string[];
}
const RadarChart: React.FC<RadarChartProps> = ({ indicators, series, legend }) => {
  debugger;
  const option = {
    title: {
      text: 'Basic Radar Chart'
    },
    legend: {
      data: legend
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
      indicator: indicators
    },
    series: series
  };

  return <ReactEcharts option={option} style={{ height: '500px', width: '800px' }} />;
};

export default RadarChart;
