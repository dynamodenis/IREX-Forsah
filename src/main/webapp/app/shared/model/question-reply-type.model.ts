export interface IQuestionReplyType {
  id?: number;
  name?: string;
  description?: string | null;
}

export const defaultValue: Readonly<IQuestionReplyType> = {};
