import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import { getBandingCriteria } from "./table-banding-criteria-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { jsPDF } from 'jspdf'; //or use your library of choice here
import autoTable from 'jspdf-autotable';
import { Box } from "@mui/material";
import { Button } from "reactstrap";
import { faDownload } from "@fortawesome/free-solid-svg-icons";

import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { ITableBandingCriteria } from "app/shared/model/tables_visualization/table-banding-criteria.model";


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

      let rowsAux = bandingCriteriaData.map((row, index) => {
        return {
            ...row,
            section: row.section.split(':')[1].trim()
          }
      });
      setBandingCriteriaRows(rowsAux);
    }
  }, [loading, bandingCriteriaData, columns]);


  const table = useMaterialReactTable({
    columns: columns,
    data: bandingCriteriaRows ? bandingCriteriaRows : [],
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

  const handleExportRows = (rows: MRT_Row<ITableBandingCriteria>[]) => {
    const doc = new jsPDF('l');
    
    const tableData = rows.map((row) => [
      row.original.section,
      row.original.subSection,
      row.original.criteria,
      row.original.fledgling,
      row.original.emerging,
      row.original.consolidating,
      row.original.sustaining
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

export default BandingCriteria;
