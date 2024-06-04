import { ITableScoringMatrixRepliesByInstitution } from "./table-scoring-matrix-reply-by-institution.model";

export interface ITableScoringMatrixRow {
  koboXPath?: string | null;
  section?: string | null;
  subSection?: string | null;
  criteria?: string | null;
  surveyId?: number | null;
  objective?: string | null;
  responses?: ITableScoringMatrixRepliesByInstitution[] | null;
}

export const defaultValue: Readonly<ITableScoringMatrixRow> = {};
