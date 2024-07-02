
export interface ISurveyDeleteableResponse {
  isDeleteable?: boolean;
  reasonCode?: number | null;
  institutions?: string[] | null;
}

export const defaultValue: Readonly<ISurveyDeleteableResponse> = {};