import React, { useState } from 'react';
import ReactECharts from 'echarts-for-react';

const BarChart = () => {
  const [option, setOption] = useState({
    xAxis: {
      type: 'category',
      data: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
    },
    yAxis: {
      type: 'value'
    },
    series: [{
      data: [120, 200, 150, 80, 70, 110, 130],
      type: 'bar',
      name: 'Sales'
    }]
  });

  const detailedData = {
    'Mon': [10, 20, 30, 40, 50, 60, 70],
    'Tue': [20, 30, 40, 50, 60, 70, 80],
    'Wed': [30, 40, 50, 60, 70, 80, 90],
    // Add more data as needed
  };

  const onEvents = {
    'click': (params) => {
      if (params.componentType === 'series') {
        setOption({
          xAxis: {
            type: 'category',
            data: ['1', '2', '3', '4', '5', '6', '7']
          },
          yAxis: {
            type: 'value'
          },
          series: [{
            data: detailedData[params.name],
            type: 'bar',
            name: 'Sales'
          }]
        });
      }
    }
  };

  return <ReactECharts option={option} onEvents={onEvents} style={{ height: '500px', width: '800px' }} />
}

export default BarChart;
