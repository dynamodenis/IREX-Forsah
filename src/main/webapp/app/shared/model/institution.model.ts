import { IUser } from 'app/shared/model/user.model';

export interface IInstitution {
  id?: number;
  name?: string;
  comment?: string | null;
  responsibleUser?: IUser | null;
}

export const defaultValue: Readonly<IInstitution> = {};
