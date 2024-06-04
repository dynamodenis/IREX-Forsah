import React, { useEffect, useMemo, useState } from "react";
import { MRT_Row, MaterialReactTable, useMaterialReactTable, type MRT_ColumnDef } from 'material-react-table'
import { ITableScoringMatrixRow } from "app/shared/model/tables_visualization/table-scoring-matrix-row.model";
import {getScoringMatrix} from "./table-scoring-matrix-reducer";
import {Translate, translate} from 'react-jhipster';
import {useAppDispatch, useAppSelector} from "app/config/store";
import LoadingSpinner from "app/shared/components/LoadingSpinner";
import { jsPDF } from 'jspdf'; //or use your library of choice here
import autoTable from 'jspdf-autotable';
import { Box, Typography } from "@mui/material";
import { Alert, Button, Table } from "reactstrap";
import FileDownloadIcon from '@mui/icons-material/FileDownload';
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faInfoCircle } from "@fortawesome/free-solid-svg-icons";
import { ITableScoringMatrix } from "app/shared/model/tables_visualization/table-scoring-matrix.model";
import Filter from "app/shared/filter/filter-component";


export const ScoringMatrix = () => {
  const dispatch = useAppDispatch();
  const loading = useAppSelector((state) => state.tableScoringMatrixReducer.loading);
  const scoringMatrixData = useAppSelector((state) => state.tableScoringMatrixReducer.entity);

  const filterState = useAppSelector((state) => state.filterSlice);
  const institutions = useAppSelector((state) => state.filterSlice.institutions);
  const years = useAppSelector((state) => state.filterSlice.years);

  const [tableSMFilterState, setTableSMFilterState] = useState({
    selectedInstitutions: [],
    selectedYears: [],
    institutions,
    years
  });

  const [scoringMatrix, setScoringMatrix] = useState([]);
  const [columns, setColumns] = useState([]);
  
  const initialColumns = useMemo(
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
      }
    ],[]
  );



  useEffect(() => {
    const selectedInstitutions = filterState.selectedInstitutions;
    const selectedYears = filterState.selectedYears;
    if (selectedInstitutions.length > 0 && selectedYears.length > 0) {
      dispatch(getScoringMatrix({selectedInstitutions, selectedYears}));
    }
  }, [dispatch, filterState.selectedInstitutions, filterState.selectedYears]);

  useEffect(() => {
    setTableSMFilterState(prevState => ({
      ...prevState,
      institutions,
      years
    }));
  }, [institutions, years]);

  useEffect(() => {
    if (!loading && scoringMatrixData.rows) {
      const adaptedValues = getScoringMatrixAdapted(scoringMatrixData);
      setColumns([...initialColumns, ...adaptedValues.institutionColumns]);
      setScoringMatrix(adaptedValues.adaptedRows);
    }
  }, [loading, scoringMatrixData, initialColumns]);

  const getScoringMatrixAdapted = (scoringMatrix: ITableScoringMatrix) => {
    let institutionColumns = [];
    for (let i = 0; i < scoringMatrix.institutions.length; i++) {
      institutionColumns.push({
        header: scoringMatrix.institutions[i].name.substring(0, 12) + `${scoringMatrix.institutions[i].name.length > 12 ? '...' : ''}`,
        accessorKey: `insti-${scoringMatrix.institutions[i].id}`,
        id: scoringMatrix.institutions[i].id
      });
    }

    let adaptedRows = [];
    for (let i = 0; i < scoringMatrix.rows.length; i++) {
      let row = scoringMatrix.rows[i];
      let adaptedRow = {
        section: row.section,
        subSection: row.subSection,
        criteria: row.criteria,
        objective: row.objective,
        responses: row.responses
      };

      for (let j = 0; j < institutionColumns.length; j++) {
        adaptedRow[institutionColumns[j].header] = '';
        for (let k = 0; k < row.responses.length; k++) {
          if (row.responses[k].institutionId === institutionColumns[j].id) {
            adaptedRow[institutionColumns[j].accessorKey] = row.responses[k].score;
          }
        }
      }

      adaptedRows.push(adaptedRow);
    }

    return {institutionColumns, adaptedRows};
  };



  const table = useMaterialReactTable({
    columns: columns.length > initialColumns.length ? columns : initialColumns,
    data: scoringMatrix ? scoringMatrix : [],
    enableRowSelection: true,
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
        position: 'sticky', width: '100%', maxWidth: '1400px' }} >
          
        {
          row.original.responses?.length > 0 ? (
            <Table striped bordered>
              <thead>
                <tr>
                  <th><Translate contentKey="irexForsahApp.tables.scoringMatrix.detailTable.columns.institution">Institution</Translate></th>
                  <th><Translate contentKey="irexForsahApp.tables.scoringMatrix.detailTable.columns.score">Score</Translate></th>
                  <th><Translate contentKey="irexForsahApp.tables.scoringMatrix.detailTable.columns.capacityBuilding">Capacity Building</Translate></th>
                  <th><Translate contentKey="irexForsahApp.tables.scoringMatrix.detailTable.columns.facilitatorComments">Facilitator Comments</Translate></th>
                </tr>
              </thead>
              <tbody>
                {
                  row.original.responses?.map((response, index) => (
                    <tr key={index}>
                      <td>{response.institutionName}</td>
                      <td>{response.score}</td>
                      <td>{response.capacityBuilding}</td>
                      <td>{response.facilitatorComments}</td>
                    </tr>
                  ))
                }
              </tbody>
            </Table>
          ) : (
            <Alert color="info" style={{width: '100%'}}>
              <Typography variant="body1" color="textSecondary">
                <FontAwesomeIcon icon={faInfoCircle} />{' '}
                <Translate contentKey="irexForsahApp.tables.scoringMatrix.detailTable.noResponses">No responses found for this row.</Translate>
              </Typography>
            </Alert>
          )
        }
        
      </Box>
    )
  });

  const handleExportRows = (rows: MRT_Row<ITableScoringMatrixRow>[]) => {
    const doc = new jsPDF();
    
    const tableData = rows.map((row) => [
      row.original.section,
      row.original.subSection,
      row.original.criteria,
      row.original.objective
    ]);

    const tableHeaders = columns.map((c) => c.header);

    autoTable(doc, {
      head: [tableHeaders],
      body: tableData,
    });

    const today = new Date();
    const formattedDate = today.toISOString().split('T')[0]; // YYYY-MM-DD
    doc.save(`ScoringMatrix-${formattedDate}.pdf`);
  };

  const handleFilterChange = (filter: {
    selectedInstitutions: number[]; selectedYears: number[]
  }) => {
    if (filter.selectedInstitutions.length > 0 && filter.selectedYears.length > 0) {
      dispatch(getScoringMatrix(filter));
      setTableSMFilterState({
        ...filter,
        institutions: tableSMFilterState.institutions,
        years: tableSMFilterState.years
      });
    } else {
      console.log("Institutions and years cannot be empty ");
    }
  }

  
  return (

    <div className="validation-wrapper">
      <div style={{marginBottom: '20px'}}>
        <Filter handleFilterChange={handleFilterChange} filterState={tableSMFilterState}/>
      </div>
      <div className="spacer20"/>

      <div style={{height: '100%'}}>
        { loading ? ( <LoadingSpinner /> ) : ( <MaterialReactTable table={table} /> ) }
      </div>
    </div>
  );
};

export default ScoringMatrix;
