import { ITableScoringMatrixRow } from "./table-scoring-matrix-row.model";

export interface ITableScoringMatrixInstitution {
  id?: number | null;
  name?: string | null;
}

export const defaultValue: Readonly<ITableScoringMatrixInstitution> = {};
