export interface IIndicator {
  id?: number;
  name?: string;
  code?: string | null;
  description?: string | null;
}

export const defaultValue: Readonly<IIndicator> = {};
