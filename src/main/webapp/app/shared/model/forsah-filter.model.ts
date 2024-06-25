import { IInstitution } from './institution.model';

export interface IFilter {
  loading?: boolean;
  errorMessage?: string | null;
  institutions?: IInstitution | [];
  years?: number[] | [];
  selectedInstitutions?: number[]; // changed from number | []
  selectedYears?: number[]; // changed from number | []
  loginName?: string | null;
}
export const defaultValue: Readonly<IFilter> = {};

