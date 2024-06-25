export interface IResponseObject {
  isError?: boolean;
  message?: string;
  data?: null;
}

export const defaultValue: Readonly<IResponseObject> = {};
