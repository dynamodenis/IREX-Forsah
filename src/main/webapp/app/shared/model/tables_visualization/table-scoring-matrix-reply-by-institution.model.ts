export interface ITableScoringMatrixRepliesByInstitution {
  surveyId?: number | null;
  institutionId?: number | null;
  institutionName?: string | null;  
  xPathSource?: string | null;
  score?: number | null;
  capacityBuilding?: string | null;
  facilitatorComments?: string | null;
}

export const defaultValue: Readonly<ITableScoringMatrixRepliesByInstitution> = {};
