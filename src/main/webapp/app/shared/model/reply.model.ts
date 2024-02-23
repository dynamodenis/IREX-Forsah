import dayjs from 'dayjs';
import { ISurvey } from 'app/shared/model/survey.model';
import { IReplyState } from 'app/shared/model/reply-state.model';
import { IApplicationUser } from 'app/shared/model/application-user.model';
import { IReplyDetails } from 'app/shared/model/reply-details.model';
import { IReplyAttachment } from 'app/shared/model/reply-attachment.model';

export interface IReply {
  id?: number;
  date?: dayjs.Dayjs;
  reviewDate?: dayjs.Dayjs | null;
  reviewComment?: string | null;
  survey?: ISurvey;
  state?: IReplyState | null;
  authorUser?: IApplicationUser | null;
  reviewUser?: IApplicationUser | null;
  replyDetails?: IReplyDetails[] | null;
  replyAttachments?: IReplyAttachment[] | null;
}

export const defaultValue: Readonly<IReply> = {};
