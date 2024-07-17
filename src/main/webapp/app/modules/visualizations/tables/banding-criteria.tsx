import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import { getBandingCriteria } from "./table-banding-criteria-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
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
          onClick={printAllRows}
        >
          <FontAwesomeIcon icon={faDownload} />{' '}
          <Translate contentKey="irexForsahApp.tables.buttons.exportAllRows" />
        </Button>

        <Button
          disabled={tbl.getRowModel().rows.length === 0}
          // export all rows as seen on the screen (respects pagination, sorting, filtering, etc.)
          onClick={() => printSelectedRows(tbl.getRowModel().rows)}
        >
          <FontAwesomeIcon icon={faDownload} />{' '}
          <Translate contentKey="irexForsahApp.tables.buttons.exportPageRows" />
        </Button>
      </Box>
    )
  });




  const printAllRows = () => {
    const rows = bandingCriteriaRows;
    
    const tableData: any[] = [];
    rows.forEach((row) => {
        tableData.push({
            section: row.section,
            subSection: row.subSection,
            criteria: row.criteria,
            fledgling: row.fledgling,
            emerging: row.emerging,
            consolidating: row.consolidating,
            sustaining: row.sustaining
        });
    });

    printPDFGroupedRows(tableData);
  }

  const printSelectedRows = (rows: MRT_Row<ITableBandingCriteria>[]) => {
    const tableData: any[] = [];
    rows.forEach((row) => {
        tableData.push({
            section: row.original.section,
            subSection: row.original.subSection,
            criteria: row.original.criteria,
            fledgling: row.original.fledgling,
            emerging: row.original.emerging,
            consolidating: row.original.consolidating,
            sustaining: row.original.sustaining
        });
    });

    printPDFGroupedRows(tableData);
  }



  const printPDFGroupedRows = (tableData: any[]) => {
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
                { text: item.fledgling || '', style: 'smallText' },
                { text: item.emerging || '', style: 'smallText' },
                { text: item.consolidating || '', style: 'smallText' },
                { text: item.sustaining || '', style: 'smallText' }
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
                { text: item.fledgling || '', style: 'smallText' },
                { text: item.emerging || '', style: 'smallText' },
                { text: item.consolidating || '', style: 'smallText' },
                { text: item.sustaining || '', style: 'smallText' }
            ]);
        } else {
            groupedData.push([
                '', 
                '', 
                { text: item.criteria || '', style: 'smallText' },
                { text: item.fledgling || '', style: 'smallText' },
                { text: item.emerging || '', style: 'smallText' },
                { text: item.consolidating || '', style: 'smallText' },
                { text: item.sustaining || '', style: 'smallText' }
            ]);
        }
    });

    const tableHeaders = columns.map((c, index) => ({
        text: c.header,
        style: 'header'
    }));

    const docDefinition = {
        pageOrientation: 'landscape',
        pageMargins: 40,
        header: {
          text: `${translate('irexForsahApp.tables.bandingCriteria.title')}`, 
          alignment: 'right', 
          margin: [0, 13, 40, 0],
          style: 'footer'
        },
        footer: function(currentPage, pageCount) { 
          return { 
            text: currentPage.toString() + ' / ' + pageCount, 
            alignment: 'right', 
            margin: [0, 0, 40, 0],
            style: 'footer'
          }
        },
        content: [
            {
                //layout: 'lightHorizontalLines',
                table: {
                    headerRows: 1,
                    widths: [80, '*', 80, '*', '*', '*', '*'],
                    body: [
                        tableHeaders,
                        ...groupedData
                    ]
                }
            }
        ],
        styles: {
            header: {
                fontSize: 15,
                bold: true,
                color: '#fafafa',
                fillColor: '#19494b',
                margin: [0, 5, 0, 5]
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
            }
        }
    };

    const today = new Date();
    const formattedDate = today.toISOString().split('T')[0]; // YYYY-MM-DD
    pdfMake.createPdf(docDefinition).download(`Banding Criteria Table - ${formattedDate}.pdf`);
  }



  return (

    <div className="validation-wrapper">

      <div style={{height: '100%'}}>
        { loading ? ( <LoadingSpinner /> ) : ( <MaterialReactTable table={table} /> ) }
      </div>
    </div>
  );
};

export default BandingCriteria;
