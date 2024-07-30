export interface IInstitutionHasAllSectionsApproved {
  institutionId?: number;
  year?: number;
  hasAllSectionsApproved?: boolean;
}

export const defaultValue: Readonly<IInstitutionHasAllSectionsApproved> = {};
