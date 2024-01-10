import { IQuestion } from 'app/shared/model/question.model';

export interface IQuestionPossibleValue {
  id?: number;
  value?: string;
  order?: number | null;
  question?: IQuestion | null;
}

export const defaultValue: Readonly<IQuestionPossibleValue> = {};
