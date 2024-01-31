import { IApplicationUser } from 'app/shared/model/application-user.model';

export interface IInstitution {
  id?: number;
  name?: string;
  comment?: string | null;
  responsibleUser?: IApplicationUser | null;
}

export const defaultValue: Readonly<IInstitution> = {};
