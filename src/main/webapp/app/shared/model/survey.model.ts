import dayjs from 'dayjs';

export interface ISurvey {
  id?: number;
  code?: string;
  version?: string;
  versionDate?: dayjs.Dayjs | null;
}

export const defaultValue: Readonly<ISurvey> = {};
