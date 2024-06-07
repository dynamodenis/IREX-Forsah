export interface ITableBandingCriteria {
  koboXPath?: string | null;
  section?: string | null;
  subSection?: string | null;
  criteria?: string | null;
  surveyId?: number | null;
  fledgling?: string | null;
  emerging?: string | null;
  consolidating?: string | null;
  sustaining?: string | null;
}

export const defaultValue: Readonly<ITableBandingCriteria> = {};
