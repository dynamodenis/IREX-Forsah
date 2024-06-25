export interface ITableReviewTemplate {
  koboXPath?: string | null;
  section?: string | null;
  subSection?: string | null;
  criteria?: string | null;
  surveyId?: number | null;
  recommendedEvidence?: string | null;
  quantifiableData?: string | null;
  recommendedStakeholders?: string | null;
  recommendedDocumentation?: string | null;
}

export const defaultValue: Readonly<ITableReviewTemplate> = {};
