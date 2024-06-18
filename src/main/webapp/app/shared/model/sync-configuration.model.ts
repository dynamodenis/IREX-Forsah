export interface ISyncConfiguration {
  id?: number;
  surveysSyncStatus?: boolean;
  repliesSyncStatus?: boolean;
}

export const defaultValue: Readonly<ISyncConfiguration> = {};
