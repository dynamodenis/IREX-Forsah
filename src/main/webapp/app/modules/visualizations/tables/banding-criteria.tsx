import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import { getBandingCriteria } from "./table-banding-criteria-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { jsPDF } from 'jspdf'; // or use your library of choice here
import autoTable from 'jspdf-autotable';
import { Box } from "@mui/material";
import { Button } from "reactstrap";
import { faDownload } from "@fortawesome/free-solid-svg-icons";

import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { ITableBandingCriteria } from "app/shared/model/tables_visualization/table-banding-criteria.model";

import pdfMake from 'pdfmake/build/pdfmake';
import pdfFonts from 'pdfmake/build/vfs_fonts';
pdfMake.vfs = pdfFonts.pdfMake.vfs;


export const BandingCriteria = () => {
  const dispatch = useAppDispatch();
  const loading = useAppSelector((state) => state.tableBandingCriteriaSlice.loading);
  const bandingCriteriaData = useAppSelector((state) => state.tableBandingCriteriaSlice.entities);

  const [bandingCriteriaRows, setBandingCriteriaRows] = useState([]);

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
        header: `${translate('irexForsahApp.tables.bandingCriteria.columns.fledgling')}`,
        accessorKey: 'fledgling',
      },
      {
        header: `${translate('irexForsahApp.tables.bandingCriteria.columns.emerging')}`,
        accessorKey: 'emerging',
      },
      {
        header: `${translate('irexForsahApp.tables.bandingCriteria.columns.consolidating')}`,
        accessorKey: 'consolidating',
      },
      {
        header: `${translate('irexForsahApp.tables.bandingCriteria.columns.sustaining')}`,
        accessorKey: 'sustaining',
      }
    ],[]
  );

  useEffect(() => {
    dispatch(getBandingCriteria());
  }, []);

  useEffect(() => {
    if (!loading && bandingCriteriaData) {

      const rowsAux = bandingCriteriaData.map((row, index) => {
        return {
            ...row,
            section: row.section.split(':')[1].trim()
          }
      });
      setBandingCriteriaRows(rowsAux);
    }
  }, [loading, bandingCriteriaData, columns]);


  const table = useMaterialReactTable({
    columns,
    data: bandingCriteriaRows ? bandingCriteriaRows : [],
    enableRowSelection: false,
    enableGrouping: true,
    enableStickyHeader: true,
    initialState: {
      // grouping: ['section', 'subSection'], //an array of columns to group by by default (can be multiple)
      pagination: { pageIndex: 0, pageSize: 20 },
    },
    muiTableContainerProps: { sx: { maxHeight: '600px' } },
    renderTopToolbarCustomActions: ({ table: tbl }) => (
      <Box sx={{ display: 'flex', gap: '16px', padding: '8px', flexWrap: 'wrap', }} >
        <Button
          disabled={tbl.getPrePaginationRowModel().rows.length === 0}
          // export all rows, including from the next page, (still respects filtering and sorting)
          //onClick={() => handleExportRows(tbl.getPrePaginationRowModel().rows) }
          onClick={exportGroupedRows}
        >
          <FontAwesomeIcon icon={faDownload} />{' '}
          <Translate contentKey="irexForsahApp.tables.buttons.exportAllRows" />
        </Button>

        <Button
          disabled={tbl.getRowModel().rows.length === 0}
          // export all rows as seen on the screen (respects pagination, sorting, filtering, etc.)
          onClick={() => handleExportRows(tbl.getRowModel().rows)}
        >
          <FontAwesomeIcon icon={faDownload} />{' '}
          <Translate contentKey="irexForsahApp.tables.buttons.exportPageRows" />
        </Button>
      </Box>
    )
  });

  const exportGroupedRows = () => {
    const data = [
      { category: 'Cat 1', sector: 'Sector 1', value: 1111 },
      { category: 'Cat 1', sector: 'Sector 1', value: 1112 },
      { category: 'Cat 1', sector: 'Sector 1', value: 1112 },
      { category: 'Cat 1', sector: 'Sector 2', value: 1121 },
      { category: 'Cat 1', sector: 'Sector 2', value: 1122 },
      { category: 'Cat 2', sector: 'Sector 1', value: 2111 },
      { category: 'Cat 2', sector: 'Sector 1', value: 2112 },
      { category: 'Cat 2', sector: 'Sector 2', value: 2121 },
      { category: 'Cat 2', sector: 'Sector 2', value: 2122 }
    ];
    
    const groupedData = [];
    let currentCategory = '';
    let currentSector = '';
    
    data.forEach((item, index) => {
        if (item.category !== currentCategory) {
            currentCategory = item.category;
            currentSector = item.sector;
            groupedData.push([
              { 
                text: item.category, 
                rowSpan: data.filter(d => d.category === currentCategory).length,
                style: [ 'header', 'anotherStyle' ]
              }, 
              { 
                text: currentSector, 
                rowSpan: data.filter(d => d.category === currentCategory && d.sector === currentSector).length,
                style: 'anotherStyle'
              }, 
              item.value
            ]
          );
        } else if (item.sector !== currentSector) {
          currentSector = item.sector;
          groupedData.push([
            '', 
            { 
              text: item.sector, 
              rowSpan: data.filter(d => d.category === currentCategory && d.sector === currentSector).length,
              style: 'anotherStyle'
            }, 
            item.value]
          );
        } else {
            groupedData.push(['', '', {text: item.value, style: 'anotherStyle'}]);
        }
    });
    

    

    const docDefinition = {
      header: 'This is the Header',
      footer: {
        columns: [
          'Left part',
          { text: 'Right part', alignment: 'right' }
        ]
      },
      content: [
          {            
            layout: 'lightHorizontalLines',
            table: {
                headerRows: 1,
                widths: ['*', '*', '*'],
                body: [
                    [
                      { 
                        text: 'Category', 
                        style: 'header'
                      },
                      { 
                        text: 'Sector', 
                        style: 'header'
                      },
                      { 
                        text: 'Value', 
                        style: 'header'
                      }],
                    ...groupedData
                ]
            }
          }
      ],
      styles: {
        header: {
          fontSize: 22,
          bold: true
        },
        anotherStyle: {
          italics: true
        }
      }
    };
    
    pdfMake.createPdf(docDefinition).download('table.pdf');
  }

  // const handleExportRows = (rows: MRT_Row<ITableBandingCriteria>[]) => {
  //   const doc = new jsPDF('l');

  //   const tableData = rows.map((row) => [
  //     row.original.section,
  //     row.original.subSection,
  //     row.original.criteria,
  //     row.original.fledgling,
  //     row.original.emerging,
  //     row.original.consolidating,
  //     row.original.sustaining
  //   ]);

  //   const tableHeaders = columns.map((c) => c.header);

  //   autoTable(doc, {
  //     head: [tableHeaders],
  //     body: tableData,
  //   });

  //   const today = new Date();
  //   const formattedDate = today.toISOString().split('T')[0]; // YYYY-MM-DD
  //   doc.save(`ReviewTemplateTable-${formattedDate}.pdf`);
  // };

  const handleExportRows = (rows: MRT_Row<ITableBandingCriteria>[]) => {
    const doc = new jsPDF();

    const data = [
      { category: 'Cat 1', sector: 'Sector 1', value: 1111 },
      { category: 'Cat 1', sector: 'Sector 1', value: 1112 },
      { category: 'Cat 1', sector: 'Sector 1', value: 1112 },
      { category: 'Cat 1', sector: 'Sector 2', value: 1121 },
      { category: 'Cat 1', sector: 'Sector 2', value: 1122 },
      { category: 'Cat 2', sector: 'Sector 1', value: 2111 },
      { category: 'Cat 2', sector: 'Sector 1', value: 2112 },
      { category: 'Cat 2', sector: 'Sector 2', value: 2121 },
      { category: 'Cat 2', sector: 'Sector 2', value: 2122 }
    ];

    const grouped = data.reduce((acc, item) => {
      acc[item.category] = acc[item.category] || {};
      acc[item.category][item.sector] = acc[item.category][item.sector] || [];
      acc[item.category][item.sector].push(item.value);
      return acc;
    }, {});

    const rowsAux = [];
    Object.entries(grouped).forEach(([category, sectors]) => {
        Object.entries(sectors).forEach(([sector, values], index) => {
            values.forEach((value, valueIndex) => {
              rowsAux.push({
                    category: index === 0 && valueIndex === 0 ? category : '',
                    sector: valueIndex === 0 ? sector : '',
                    value: value
                });
            });
        });
    });

    const tableRows = rowsAux;

// Añadir tabla al documento
  autoTable(doc, {
      head: [['Category', 'Sector', 'Value']],
      body: tableRows.map(row => [row.category, row.sector, row.value]),
      theme: 'grid',
      styles: { overflow: 'linebreak' },
      bodyStyles: { valign: 'top' },
      columnStyles: { text: { cellWidth: 'auto' } },
      didDrawCell: (data) => {
          console.log(data.column.index);
      },
  });



  // Guardar el PDF
  doc.save('table.pdf');


  };


  return (

    <div className="validation-wrapper">

      <div style={{height: '100%'}}>
        { loading ? ( <LoadingSpinner /> ) : ( <MaterialReactTable table={table} /> ) }
      </div>
    </div>
  );
};

export default BandingCriteria;
