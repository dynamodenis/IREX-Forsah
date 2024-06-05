export interface ITableScoringMatrixRow {
  koboXPath?: string | null;
  section?: string | null;
  subSection?: string | null;
  criteria?: string | null;
  surveyId?: number | null;
  objective?: string | null;
  score?: number | null;
  capacityBuilding?: string | null;
  facilitatorComments?: string | null;
}

export const defaultValue: Readonly<ITableScoringMatrixRow> = {};
