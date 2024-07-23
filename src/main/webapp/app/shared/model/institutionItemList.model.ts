export interface IInstitutionItemList {
  id?: number;
  name?: string;
  acronym?: string;
  comment?: string | null;
  regionName?: string;
  governorateName?: string | null;
  logo?: any | null;
}

export const defaultValue: Readonly<IInstitutionItemList> = {};
