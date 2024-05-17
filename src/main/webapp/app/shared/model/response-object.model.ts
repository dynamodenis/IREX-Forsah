export interface IResponseObject {
  isError?: boolean;
  message?: string;
  data?: any | null;
}

export const defaultValue: Readonly<IResponseObject> = {};
