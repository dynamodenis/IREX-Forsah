export interface IReplyState {
  id?: number;
  name?: string;
  active?: boolean;
}

export const defaultValue: Readonly<IReplyState> = {
  active: false,
};
