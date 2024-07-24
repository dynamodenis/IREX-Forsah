
export interface IInstitutionDeleteableResponse {
  isDeleteable?: boolean;
  reasonCode?: number | null;
  repliesCount?: number | null;
  surveysToDoCount?: number | null;
  users?: string[] | null;
  surveys?: string[] | null;
}

export const defaultValue: Readonly<IInstitutionDeleteableResponse> = {};