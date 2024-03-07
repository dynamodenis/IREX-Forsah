import { IUser } from 'app/shared/model/user.model';

export interface IApplicationUser {
  id?: number;
  token?: string | null;
  koboValidated?: boolean | null;
  emailValidated?: boolean | null;
  internalUser?: IUser | null;
}

export const defaultValue: Readonly<IApplicationUser> = {
  koboValidated: false,
  emailValidated: false,
};
