import { ISurvey } from 'app/shared/model/survey.model';
import { IQuestionReplyType } from 'app/shared/model/question-reply-type.model';
import { IIndicator } from 'app/shared/model/indicator.model';
import { IQuestionPossibleValue } from 'app/shared/model/question-possible-value.model';

export interface IQuestion {
  id?: number;
  question?: string;
  description?: string | null;
  order?: number | null;
  koboXPath?: string | null;
  koboName?: string | null;
  survey?: ISurvey;
  questionReplyType?: IQuestionReplyType | null;
  indicator?: IIndicator | null;
  possibleValues?: IQuestionPossibleValue[] | null;
}

export const defaultValue: Readonly<IQuestion> = {};
