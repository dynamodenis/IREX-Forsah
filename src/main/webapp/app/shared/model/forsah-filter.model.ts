import { IInstitution } from './institution.model';

export interface IFilter {
  loading?: boolean;
  errorMessage?: string | null;
  institution?: IInstitution | [];
  years?: number[] | [];
  loginName?: String | null;
}
export const defaultValue: Readonly<IFilter> = {};

