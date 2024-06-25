import { ITableScoringMatrixRow } from "./table-scoring-matrix-row.model";

export interface ITableScoringMatrix {
  rows?: ITableScoringMatrixRow[] | null;
}

export const defaultValue: Readonly<ITableScoringMatrix> = {};
