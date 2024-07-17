import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import {getReviewTemplate} from "./table-review-template-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { Box } from "@mui/material";
import { Button } from "reactstrap";
import { faDownload } from "@fortawesome/free-solid-svg-icons";

import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { ITableReviewTemplate } from "app/shared/model/tables_visualization/table-review-template.model";

import pdfMake from 'pdfmake/build/pdfmake';
import pdfFonts from 'pdfmake/build/vfs_fonts';
pdfMake.vfs = pdfFonts.pdfMake.vfs;


export const ReviewTemplate = () => {
  const dispatch = useAppDispatch();
  const loading = useAppSelector((state) => state.tableReviewTemplateReducer.loading);
  const reviewTemplateData = useAppSelector((state) => state.tableReviewTemplateReducer.entities);

  const [reviewTemplateRows, setReviewTemplateRows] = useState([]);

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
        header: `${translate('irexForsahApp.tables.reviewTemplate.columns.recommendedEvidence')}`,
        accessorKey: 'recommendedEvidence',
      },
      {
        header: `${translate('irexForsahApp.tables.reviewTemplate.columns.quantifiableData')}`,
        accessorKey: 'quantifiableData',
      },
      {
        header: `${translate('irexForsahApp.tables.reviewTemplate.columns.recommendedStakeholders')}`,
        accessorKey: 'recommendedStakeholders',
      },
      {
        header: `${translate('irexForsahApp.tables.reviewTemplate.columns.recommendedDocumentation')}`,
        accessorKey: 'recommendedDocumentation',
      }
    ],[]
  );

  useEffect(() => {
    dispatch(getReviewTemplate());
  }, []);



  useEffect(() => {
    if (!loading && reviewTemplateData) {

      const rowsAux = reviewTemplateData.map((row, index) => {
        return {
            ...row,
            section: row.section.split(':')[1].trim()
          }
      });
      setReviewTemplateRows(rowsAux);
    }
  }, [loading, reviewTemplateData, columns]);


  const table = useMaterialReactTable({
    columns,
    data: reviewTemplateRows ? reviewTemplateRows : [],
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
        {/* <Button
          disabled={ !table.getIsSomeRowsSelected() && !table.getIsAllRowsSelected() }
          //only export selected rows
          onClick={() => handleExportRows(table.getSelectedRowModel().rows)}
          startIcon={<FileDownloadIcon />}
        >
          <Translate contentKey="irexForsahApp.tables.buttons.exportSelectedRows" />
        </Button> */}
      </Box>
    )
  });

  const printAllRows = () => {
    const tableData: any[] = [];
    reviewTemplateRows.forEach((row) => {
        tableData.push({
            section: row.section,
            subSection: row.subSection,
            criteria: row.criteria,
            recommendedEvidence: row.recommendedEvidence,
            quantifiableData: row.quantifiableData,
            recommendedStakeholders: row.recommendedStakeholders,
            recommendedDocumentation: row.recommendedDocumentation
        });
    });

    printPDFGroupedRows(tableData);
  }

  const printSelectedRows = (rows: MRT_Row<ITableReviewTemplate>[]) => {
    const tableData: any[] = [];
    rows.forEach((row) => {
        tableData.push({
            section: row.original.section,
            subSection: row.original.subSection,
            criteria: row.original.criteria,
            recommendedEvidence: row.original.recommendedEvidence,
            quantifiableData: row.original.quantifiableData,
            recommendedStakeholders: row.original.recommendedStakeholders,
            recommendedDocumentation: row.original.recommendedDocumentation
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
                { text: item.recommendedEvidence || '', style: 'smallText' },
                { text: item.quantifiableData || '', style: 'smallText' },
                { text: item.recommendedStakeholders || '', style: 'smallText' },
                { text: item.recommendedDocumentation || '', style: 'smallText' }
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
                { text: item.recommendedEvidence || '', style: 'smallText' },
                { text: item.quantifiableData || '', style: 'smallText' },
                { text: item.recommendedStakeholders || '', style: 'smallText' },
                { text: item.recommendedDocumentation || '', style: 'smallText' }
            ]);
        } else {
            groupedData.push([
                '', 
                '', 
                { text: item.criteria || '', style: 'smallText' },
                { text: item.recommendedEvidence || '', style: 'smallText' },
                { text: item.quantifiableData || '', style: 'smallText' },
                { text: item.recommendedStakeholders || '', style: 'smallText' },
                { text: item.recommendedDocumentation || '', style: 'smallText' }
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
          text: `${translate('irexForsahApp.tables.reviewTemplate.title')}`, 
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
    pdfMake.createPdf(docDefinition).download(`Review Template Table - ${formattedDate}.pdf`);
  }

  return (

    <div className="validation-wrapper">

      <div style={{height: '100%'}}>
        { loading ? ( <LoadingSpinner /> ) : ( <MaterialReactTable table={table} /> ) }
      </div>
    </div>
  );
};

export default ReviewTemplate;
