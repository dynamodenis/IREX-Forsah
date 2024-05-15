import {IUserHome} from "app/shared/model/user.model";

export interface IChartsModel {
  loading: boolean;
  radarData: any;
  barChartData: any;
  errorMessage: string | null;
}

export const initialState: IChartsModel = {
  loading: false,
  errorMessage: null,
  radarData: [],
  barChartData: [],
};
