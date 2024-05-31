import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import { ITableScoringMatrix } from "app/shared/model/table-scoring-matrix.model";
import {getScoringMatrix} from "./table-scoring-matrix-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { jsPDF } from 'jspdf'; //or use your library of choice here
import autoTable from 'jspdf-autotable';
import { Box, Typography } from "@mui/material";
import { Button, Table } from "reactstrap";
import FileDownloadIcon from '@mui/icons-material/FileDownload';

export const ScoringMatrix = () => {
  const dispatch = useAppDispatch();
  const loading = useAppSelector((state) => state.tableScoringMatrixReducer.loading);
  const scoringMatrix = useAppSelector((state) => state.tableScoringMatrixReducer.entities);

  const scoringMatrixColumns = useMemo<MRT_ColumnDef<ITableScoringMatrix>[]>(    
    () => [
      {
        header: `${translate('irexForsahApp.tables.columns.section') }`,
        accessorKey: 'section',
      },
      {
        header: `${translate('irexForsahApp.tables.columns.subsection') }`,
        accessorKey: 'subSection',
      },
      {
        header: `${translate('irexForsahApp.tables.columns.criteria') }`,
        accessorKey: 'criteria', 
      },
      {
        header: `${translate('irexForsahApp.tables.columns.objective') }`,
        accessorKey: 'objective',
      }
    ],
    [],    
  );


  useEffect(() => {
    dispatch(getScoringMatrix());
  }, []);

  const table = useMaterialReactTable({
    columns: scoringMatrixColumns,
    data: scoringMatrix,
    enableRowSelection: true,
    enableGrouping: true,
    initialState: {
      grouping: ['section', 'subSection'], //an array of columns to group by by default (can be multiple)
      pagination: { pageIndex: 0, pageSize: 20 },
    },
    muiTableContainerProps: { sx: { maxHeight: '600px' } },
    renderTopToolbarCustomActions: ({ table }) => (
      <Box sx={{ display: 'flex', gap: '16px', padding: '8px', flexWrap: 'wrap', }} >
        <Button
          disabled={table.getPrePaginationRowModel().rows.length === 0}
          //export all rows, including from the next page, (still respects filtering and sorting)
          onClick={() =>
            handleExportRows(table.getPrePaginationRowModel().rows)
          }
          startIcon={<FileDownloadIcon />}
        >
          <Translate contentKey="irexForsahApp.tables.buttons.exportAllRows" />
        </Button>
        <Button
          disabled={table.getRowModel().rows.length === 0}
          //export all rows as seen on the screen (respects pagination, sorting, filtering, etc.)
          onClick={() => handleExportRows(table.getRowModel().rows)}
          startIcon={<FileDownloadIcon />}
        >
          <Translate contentKey="irexForsahApp.tables.buttons.exportPageRows" />
        </Button>
        <Button
          disabled={ !table.getIsSomeRowsSelected() && !table.getIsAllRowsSelected() }
          //only export selected rows
          onClick={() => handleExportRows(table.getSelectedRowModel().rows)}
          startIcon={<FileDownloadIcon />}
        >
          <Translate contentKey="irexForsahApp.tables.buttons.exportSelectedRows" />
        </Button>
      </Box>
    ),
    renderDetailPanel: ({ row }) => (
      <Box sx={{ alignItems: 'center', display: 'flex', justifyContent: 'space-around', 
        maxWidth: '1000px', position: 'sticky', width: '100%', }} >
        
        
        <Table  striped>
          <thead>
            <tr>
              <th>ETVTC</th>
              <th>HHTC</th>
              <th>NECC</th>
              <th>PPU</th>
              <th>SVTC</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>2</td>
              <td>3</td>
              <td>2</td>
              <td>3</td>
              <td>3</td>
            </tr>
          </tbody>
        </Table>
      </Box>
    )
  });

  const handleExportRows = (rows: MRT_Row<ITableScoringMatrix>[]) => {
    const doc = new jsPDF();
    
    const tableData = rows.map((row) => [
      row.original.section,
      row.original.subSection,
      row.original.criteria,
      row.original.objective
    ]);

    const tableHeaders = scoringMatrixColumns.map((c) => c.header);

    autoTable(doc, {
      head: [tableHeaders],
      body: tableData,
    });

    const today = new Date();
    const formattedDate = today.toISOString().split('T')[0]; // YYYY-MM-DD
    doc.save(`ScoringMatrix-${formattedDate}.pdf`);
  };

  
  return (
    <div>
      <div style={{height: '100%'}}>
        {loading ? (
          <LoadingSpinner />
        ) : (
          <MaterialReactTable table={table} />
        )         
        }
      </div>
    </div>
  );
};

export default ScoringMatrix;
