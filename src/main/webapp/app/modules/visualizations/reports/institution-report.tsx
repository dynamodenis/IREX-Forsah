import React, { useEffect, useMemo, useState } from "react";
import { getScoringMatrix } from "../tables/table-scoring-matrix-reducer";
import {Translate, translate} from 'react-jhipster';
import { useAppDispatch, useAppSelector } from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { Alert, Button, Col, Row } from "reactstrap";
import Filter from "app/shared/filter/filter-component";
import { faCheck, faDownload, faRefresh } from "@fortawesome/free-solid-svg-icons";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";

import * as echarts from 'echarts/core';
import { RadarChart, BarChart } from 'echarts/charts';
import { TitleComponent, TooltipComponent, LegendComponent, ToolboxComponent, RadarComponent } from 'echarts/components';
import { CanvasRenderer } from 'echarts/renderers';
import { getRadarData } from "app/modules/charts/radar-chart-reducer"; 
import { getBarData } from "app/modules/charts/bar-chart-reducer";

import pdfMake from 'pdfmake/build/pdfmake';
import pdfFonts from 'pdfmake/build/vfs_fonts';
import { set } from "lodash";
pdfMake.vfs = pdfFonts.pdfMake.vfs;


export const InstitutionReport = () => {
  const dispatch = useAppDispatch();

  echarts.use([
    RadarChart,
    BarChart,
    TitleComponent,
    TooltipComponent,
    LegendComponent,
    RadarComponent,
    CanvasRenderer
  ]);

  const radarLegend = useAppSelector((state) => state.radarChartsSlice.radarData.legend);
  const radarIndicators = useAppSelector((state) => state.radarChartsSlice.radarData.indicators);
  const radarSeries = useAppSelector((state) => state.radarChartsSlice.radarData.series);
  const radarLoading = useAppSelector((state) => state.radarChartsSlice.loading);
  const [radarChartBase64 , setRadarChartBase64] = useState(null);

  const barChart = useAppSelector((state) => state.barChartSlice.barChartData)
  const barLoading = useAppSelector((state) => state.barChartSlice.loading);
  const [barChartBase64 , setBarChartBase64] = useState(null);

  const loadingScoringMatrix = useAppSelector((state) => state.tableScoringMatrixReducer.loading);
  const scoringMatrixData = useAppSelector((state) => state.tableScoringMatrixReducer.entity);

  const filterState = useAppSelector((state) => state.filterSlice);
  const institutions = useAppSelector((state) => state.filterSlice.institutions);
  const years = useAppSelector((state) => state.filterSlice.years);

  const [reportFilterState, setReportFilterState] = useState({
    selectedInstitutions: [],
    selectedYears: [],
    institutions,
    years
  });

  
  const [institutionSelected, setInstitutionSelected] = useState(null);
  const [yearSelected, setYearSelected] = useState('');

  const columns = useMemo(
    () => [
      {
        header: `${translate('irexForsahApp.tables.columns.section')}`,
        accessorKey: 'section',
      },
      {
        header: `${translate('irexForsahApp.tables.columns.subsection')}`,
        accessorKey: 'subSection',
      },
      {
        header: `${translate('irexForsahApp.tables.columns.criteria')}`,
        accessorKey: 'criteria',
      },
      {
        header: `${translate('irexForsahApp.tables.columns.objective')}`,
        accessorKey: 'objective',
      },
      {
        header: `${translate('irexForsahApp.tables.scoringMatrix.columns.score')}`,
        accessorKey: 'score',
      },
      {
        header: `${translate('irexForsahApp.tables.scoringMatrix.columns.capacityBuilding')}`,
        accessorKey: 'capacityBuilding',
      },
      {
        header: `${translate('irexForsahApp.tables.scoringMatrix.columns.facilitatorComments')}`,
        accessorKey: 'facilitatorComments',
      }
    ],[]
  );

  useEffect(() => {
    const selectedInstitutions = filterState.selectedInstitutions;
    const selectedYears = filterState.selectedYears;
    if (selectedInstitutions && selectedInstitutions.length > 0 && selectedYears && selectedYears.length > 0) {
      dispatch(getScoringMatrix({selectedInstitutions, selectedYears}));
    }
  }, [dispatch, filterState.selectedInstitutions, filterState.selectedYears]);

  useEffect(() => {
    setReportFilterState(prevState => ({
      ...prevState,
      institutions,
      years
    }));
  }, [institutions, years]);


  useEffect(() => {
    if (radarSeries && radarSeries.length > 0) {
      const chartDataURL = generateChartImage(radarOption);
      setRadarChartBase64(chartDataURL);
    }
  }, [radarSeries]);

  useEffect(() => {
    if (barChart) {
      let xData = []
      if (barChart.xAxis.data.length > 0 && Array.isArray(barChart.xAxis.data)) {
        xData = barChart.xAxis.data.map(data => {
          const splitData = data.split(":");
          return splitData.length > 1 ? splitData[1].trim() : data;
        });
      }
      const seriesDataValues = extractDataValues(barChart.series);
      const initialOption = {
        title: {
          text: '',
        },
        animation: false,
        xAxis: {
          data: xData,
          axisLabel: {
            interval: 0,
            formatter (value: string) {
              return value + ' ';
            }
          },
          axisTick: {show: true},
        },
        yAxis: {},
        legend: {
          data: seriesDataValues.map(series => series.name),
          textStyle: {
            fontSize: 17,
            fontWeight: 'bold'
          }
        },        
        series: seriesDataValues.map(series => ({
          ...series,
          itemStyle: {
            color: '#19494b'
          },
          emphasis: {
            focus: 'series'
          },
          label: {
            show: true,
            position: 'top',
            verticalAlign: 'middle',
            formatter (params: any) {
              return params.value;
            }
          }
        }))
      };

      const chartDataURL = generateChartImage(initialOption);
      setBarChartBase64(chartDataURL);
    }
  },[barChart]);

  const extractDataValues = (series: any[]): any[] => {
    const groupedData: any = {};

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

  const radarOption = {
    title: {
      text: '',
    },
    animation: false,
    legend: {
      data: radarLegend && radarLegend.data ? radarLegend.data : [],
      textStyle: {
        fontSize: 17,
        fontWeight: 'bold'
      }
    },
    radar: {
      indicator: radarIndicators
    },
    series: radarSeries ? radarSeries.map((seriesItem: any, index: number) => ({
      ...seriesItem,
      itemStyle: {
        color: '#19494b'
      },
      label: {
        show: true,
        position: 'top',
        verticalAlign: 'middle',
        formatter (params: any) {
          return params.value;
        }
      }
    })) : []
  };

  const generateChartImage = (option) => {
    // Create a hidden div to render the chart
    const chartDiv = document.createElement('div');
    chartDiv.style.width = '100%';
    chartDiv.style.height = '700px';
    document.body.appendChild(chartDiv);
  
    // Create echart instance
    const chart = echarts.init(chartDiv);
    chart.setOption(option);

    // Get the base64 image URL
    const chartDataURL = chart.getDataURL({
      pixelRatio: 2,
      backgroundColor: '#fff'
    });
  
    // Destroy the echarts instance and remove the div from the DOM
    chart.dispose();
    document.body.removeChild(chartDiv);
  
    return chartDataURL;
  }; 
  

  const getTableData = () => {
    const rows = scoringMatrixData.rows;
    
    const tableData: any[] = [];
    rows.forEach((row) => {
        tableData.push({
            section: row.section,
            subSection: row.subSection,
            criteria: row.criteria,
            objective: row.objective,
            score: row.score,
            capacityBuilding: row.capacityBuilding,
            facilitatorComments: row.facilitatorComments
        });
    });

    const groupedData: any[] = [];
    let currentSection = '';
    let currentSubSection = '';

    tableData.forEach((item) => {
        if (item.section !== currentSection) {
            currentSection = item.section;
            currentSubSection = item.subSection;
            groupedData.push([
                { 
                    text: currentSection, 
                    rowSpan: tableData.filter(d => d.section === currentSection).length,
                    style: 'group1'
                }, 
                { 
                    text: currentSubSection, 
                    rowSpan: tableData.filter(d => d.section === currentSection && d.subSection === currentSubSection).length,
                    style: 'group2'
                }, 
                { text: item.criteria || '', style: 'smallText' },
                { text: item.objective || '', style: 'smallText' },
                { text: item.score || '', style: 'smallText', alignment: 'center' },
                { text: item.capacityBuilding || '', style: 'smallText' },
                { text: item.facilitatorComments || '', style: 'smallText' }
            ]);
        } else if (item.subSection !== currentSubSection) {
            currentSubSection = item.subSection;
            groupedData.push([
                '', 
                { 
                    text: item.subSection, 
                    rowSpan: tableData.filter(d => d.section === currentSection && d.subSection === currentSubSection).length,
                    style: 'group2'
                }, 
                { text: item.criteria || '', style: 'smallText' },
                { text: item.objective || '', style: 'smallText' },
                { text: item.score || '', style: 'smallText', alignment: 'center' },
                { text: item.capacityBuilding || '', style: 'smallText' },
                { text: item.facilitatorComments || '', style: 'smallText' }
            ]);
        } else {
            groupedData.push([
                '', 
                '', 
                { text: item.criteria || '', style: 'smallText' },
                { text: item.objective || '', style: 'smallText' },
                { text: item.score || '', style: 'smallText', alignment: 'center' },
                { text: item.capacityBuilding || '', style: 'smallText' },
                { text: item.facilitatorComments || '', style: 'smallText' }
            ]);
        }
    });

    const tableHeaders = columns.map((c) => ({
        text: c.header,
        style: 'tableHeader'
    }));

    const response = {
        tableHeaders,
        groupedData
    };
    return response;
    
  };

  const buildPdfContent = () => {
    const { tableHeaders, groupedData } = getTableData();
    const pdfContent = [
      { text: institutionSelected.name, style: 'header', margin: [0, 40, 0, 0] },
      { text: `(${institutionSelected.acronym})`, style: 'subHeader' },
      { text: `${translate('irexForsahApp.tables.institutionReport.information')}`, style: 'subheaderWithMargin' },

      { text: `${institutionSelected.address}`, style: 'bold' },
      { text: `${institutionSelected.region.name}${(institutionSelected.governorate ? ', ' + institutionSelected.governorate.name : '')}`, margin: [0, 0, 0, 20]},

      { columns: [
        {
          stack: [
            { text: `${translate('irexForsahApp.dataValidation.infoTitles.contactName')}`, style: 'bold' },
            `${institutionSelected.focalPointName}`
          ]
        },
        {
          stack: [
            { text: `${translate('irexForsahApp.dataValidation.infoTitles.contactNumber')}`, style: 'bold' },
            `${institutionSelected.telephone} / ${institutionSelected.mobilePhone} / ${institutionSelected.email}`,
          ]
        }
      ], margin: [0, 0, 0, 20]},

      { columns: [
        {
          stack: [
            { text: `${translate('irexForsahApp.institution.accreditationBody')}`, style: 'bold' },
            `${institutionSelected.accreditationBody.name}`
          ]
        },
        {
          stack: [
            { text: `${translate('irexForsahApp.institution.programLevel')}`, style: 'bold' },
            `${institutionSelected.programLevel.name}`,
          ]
        }
      ], margin: [0, 0, 0, 20]},


      { text: `${translate('visualisation.charts.subSectionComparison')}`, style: 'header', pageBreak: 'before' },
      { image: radarChartBase64, width: 900, margin: [0, 50, 0, 0], alignment: 'center'},
      
      { text: `${translate('visualisation.charts.sectionComparison')}`, style: 'header', pageBreak: 'before' },
      { image: barChartBase64, width: 900, margin: [0, 50, 0, 0], alignment: 'center'},
      
      { text: `${translate('irexForsahApp.tables.scoringMatrix.title')}`, style: 'header', margin: [0, 10, 0, 10], pageBreak: 'before' },
      {
        //layout: 'lightHorizontalLines',
        table: {
            headerRows: 1,
            widths: [70, '*', '*', '*', 40, '*', '*'],
            body: [
                tableHeaders,
                ...groupedData
            ]
        }
      }
    ];

    return pdfContent;
  };
  
  const printPDF = () => {
    const pdfContent = buildPdfContent();

    const docDefinition = {
      pageOrientation: 'landscape',
      pageMargins: 40,
      header: {
        columns: [
          { text: `${translate('irexForsahApp.tables.institutionReport.title')}`, alignment: 'left', margin: [40, 13, 0, 0], style: 'footer'},
          { text: institutionSelected.name + ' | ' + yearSelected, alignment: 'right', margin: [0, 13, 40, 0], style: 'footer'}
        ]
      },        
      footer: function(currentPage, pageCount) {
          return {
              columns: [
                  { text: currentPage.toString() + ' / ' + pageCount, alignment: 'right', margin: [0, 0, 40, 0], style: 'footer'}
              ]
          };
      },
      content: pdfContent,
      styles: {  
        header: {
          fontSize: 23,
          bold: true,
          color: '#19494b'
        },
        subheader: {
          fontSize: 15,
          bold: true,
          italics: true
        },          
        subheaderWithMargin: {
          fontSize: 15,
          bold: true,
          margin: [0, 40, 0, 5],
          color: '#19494b'
        },          
        tableHeader: {
          fontSize: 15,
          bold: true,
          color: '#fafafa',
          fillColor: '#19494b',
          margin: [0, 10, 0, 0]
        },
        group1: {
          fontSize: 13,
          bold: true,
          italics: true,
          color: '#19494b'
        },
        group2: {
          bold: true,
          italics: true,
          color: '#19494b'
        },
        smallText: {
          fontSize: 10
        },
        footer: {
          fontSize: 9,
          bold: true,
          italics: true
        },
        bold: {
          bold: true
        }
      }
    };

    const today = new Date();
    const formattedDate = today.toISOString().split('T')[0]; // YYYY-MM-DD
    pdfMake.createPdf(docDefinition).download(`${institutionSelected.name} - ${yearSelected} - InstitutionReport-${formattedDate}.pdf`);
  }


  const handleFilterChange = (filter: { selectedInstitutions: number[]; selectedYears: number[] }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      dispatch(getScoringMatrix(filter));
      dispatch(getRadarData(filter));
      dispatch(getBarData(filter));
      setReportFilterState({
        ...filter,
        institutions: reportFilterState.institutions,
        years: reportFilterState.years
      });
      const institution = reportFilterState.institutions.find(i => i.id === filter.selectedInstitutions[0]);
      setInstitutionSelected(institution);
      setYearSelected(filter.selectedYears[0].toString());
    }
  }


  return (

    <div className="validation-wrapper">
      <div style={{marginBottom: '20px'}}>
        <Filter handleFilterChange={handleFilterChange} filterState={reportFilterState}
          maxInstitutions={1} useDefaults={false}/>
      </div>
      <div className="spacer20"/>

      <div style={{height: '100%'}}>

        { institutionSelected && yearSelected && (
          <Row>
            <Col>
              <Alert color='success'>
                <div className="justify-content-between" style={{display: 'flex'}}>
                  <span><Translate contentKey="irexForsahApp.tables.institutionReport.institutionData" /></span>
                  <FontAwesomeIcon icon={faCheck} size="xl" />
                </div>
              </Alert>
            </Col>

            <Col>
              <Alert color={loadingScoringMatrix ? 'info' : 'success'}>
                <div className="justify-content-between" style={{display: 'flex'}}>
                  <span><Translate contentKey="irexForsahApp.tables.institutionReport.matrixData" /></span>
                  {
                    loadingScoringMatrix ? 
                    ( <FontAwesomeIcon icon={faRefresh} spin size="xl" /> ) : 
                    ( <FontAwesomeIcon icon={faCheck} size="xl" /> )
                  }
                </div>
              </Alert>
            </Col>

            <Col>
              <Alert color={radarLoading ? 'info' : 'success'}>
                <div className="justify-content-between" style={{display: 'flex'}}>
                  <span><Translate contentKey="irexForsahApp.tables.institutionReport.subSectionData" /></span>
                  {
                    radarLoading ? 
                    ( <FontAwesomeIcon icon={faRefresh} spin size="xl" /> ) : 
                    ( <FontAwesomeIcon icon={faCheck} size="xl" /> )
                  }
                </div>
              </Alert>
            </Col>

            <Col>
              <Alert color={barLoading ? 'info' : 'success'}>
                <div className="justify-content-between" style={{display: 'flex'}}>
                  <span><Translate contentKey="irexForsahApp.tables.institutionReport.sectionData" /></span>
                  {
                    barLoading ? 
                    ( <FontAwesomeIcon icon={faRefresh} spin size="xl" /> ) : 
                    ( <FontAwesomeIcon icon={faCheck} size="xl" /> )
                  }
                </div>
              </Alert>
            </Col>
          </Row>
        )}

        { scoringMatrixData && scoringMatrixData.rows && scoringMatrixData.rows.length > 0 &&
          radarChartBase64 && radarSeries.length > 0 && barChartBase64 && institutionSelected && yearSelected && 
          !loadingScoringMatrix && !radarLoading && !barLoading && (

          <div style={{textAlign: 'center', marginTop: 20}}>
            <Row><span><Translate contentKey="irexForsahApp.tables.institutionReport.clickToDownload" /> </span></Row>
            <Button color="primary" onClick={printPDF} style={{marginTop: 5}}>
              <FontAwesomeIcon icon={faDownload} /> <Translate contentKey="irexForsahApp.tables.institutionReport.download" />
            </Button>
          </div>
        ) }
      </div>
    </div>
  );
};

export default InstitutionReport;
