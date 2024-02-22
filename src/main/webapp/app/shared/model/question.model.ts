import { ISurvey } from 'app/shared/model/survey.model';
import { IIndicator } from 'app/shared/model/indicator.model';

export interface IQuestion {
  id?: number;
  question?: string;
  description?: string | null;
  koboXPath?: string | null;
  koboName?: string | null;
  survey?: ISurvey;
  indicator?: IIndicator | null;
}

export const defaultValue: Readonly<IQuestion> = {};
