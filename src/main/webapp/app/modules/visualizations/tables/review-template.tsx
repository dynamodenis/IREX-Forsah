import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import {getReviewTemplate} from "./table-review-template-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { jsPDF } from 'jspdf'; //or use your library of choice here
import autoTable from 'jspdf-autotable';
import { Box } from "@mui/material";
import { Button } from "reactstrap";
import { faDownload } from "@fortawesome/free-solid-svg-icons";

import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { ITableReviewTemplate } from "app/shared/model/tables_visualization/table-review-template.model";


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

      let rowsAux = reviewTemplateData.map((row, index) => {
        return {
            ...row,
            section: row.section.split(':')[1].trim()
          }
      });
      setReviewTemplateRows(rowsAux);
    }
  }, [loading, reviewTemplateData, columns]);


  const table = useMaterialReactTable({
    columns: columns,
    data: reviewTemplateRows ? reviewTemplateRows : [],
    enableRowSelection: false,
    enableGrouping: true,
    enableStickyHeader: true,
    initialState: {
      //grouping: ['section', 'subSection'], //an array of columns to group by by default (can be multiple)
      pagination: { pageIndex: 0, pageSize: 20 },
    },
    muiTableContainerProps: { sx: { maxHeight: '600px' } },
    renderTopToolbarCustomActions: ({ table }) => (
      <Box sx={{ display: 'flex', gap: '16px', padding: '8px', flexWrap: 'wrap', }} >
        <Button
          disabled={table.getPrePaginationRowModel().rows.length === 0}
          //export all rows, including from the next page, (still respects filtering and sorting)
          onClick={() => handleExportRows(table.getPrePaginationRowModel().rows) }
        >
          <FontAwesomeIcon icon={faDownload} />{' '}
          <Translate contentKey="irexForsahApp.tables.buttons.exportAllRows" />
        </Button>

        <Button
          disabled={table.getRowModel().rows.length === 0}
          //export all rows as seen on the screen (respects pagination, sorting, filtering, etc.)
          onClick={() => handleExportRows(table.getRowModel().rows)}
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

  const handleExportRows = (rows: MRT_Row<ITableReviewTemplate>[]) => {
    const doc = new jsPDF('l');
    
    const tableData = rows.map((row) => [
      row.original.section,
      row.original.subSection,
      row.original.criteria,
      row.original.recommendedEvidence,
      row.original.quantifiableData,
      row.original.recommendedStakeholders,
      row.original.recommendedDocumentation
    ]);

    const tableHeaders = columns.map((c) => c.header);

    autoTable(doc, {
      head: [tableHeaders],
      body: tableData,
    });

    const today = new Date();
    const formattedDate = today.toISOString().split('T')[0]; // YYYY-MM-DD
    doc.save(`ReviewTemplateTable-${formattedDate}.pdf`);
  };

    
  return (

    <div className="validation-wrapper">
      
      <div style={{height: '100%'}}>
        { loading ? ( <LoadingSpinner /> ) : ( <MaterialReactTable table={table} /> ) }
      </div>
    </div>
  );
};

export default ReviewTemplate;
