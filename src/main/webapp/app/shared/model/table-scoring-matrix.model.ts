export interface ITableScoringMatrix {
  koboXPath?: string | null;
  section?: string | null;
  subSection?: string | null;
  criteria?: string | null;
  surveyId?: number | null;
  objective?: string | null;
}

export const defaultValue: Readonly<ITableScoringMatrix> = {};
