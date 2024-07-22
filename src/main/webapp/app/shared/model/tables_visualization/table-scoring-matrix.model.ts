import { IInstitution } from "../institution.model";
import { ITableScoringMatrixRow } from "./table-scoring-matrix-row.model";

export interface ITableScoringMatrix {
  rows?: ITableScoringMatrixRow[] | null;
  institutions?: IInstitution[] | null;
}

export const defaultValue: Readonly<ITableScoringMatrix> = {};
