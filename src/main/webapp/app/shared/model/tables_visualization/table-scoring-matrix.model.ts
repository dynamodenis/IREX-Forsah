import { ITableScoringMatrixInstitution } from "./table-scoring-matrix-institution.model";
import { ITableScoringMatrixRow } from "./table-scoring-matrix-row.model";

export interface ITableScoringMatrix {
  rows?: ITableScoringMatrixRow[] | null;
  institutions?: ITableScoringMatrixInstitution[] | null;
}

export const defaultValue: Readonly<ITableScoringMatrix> = {};
