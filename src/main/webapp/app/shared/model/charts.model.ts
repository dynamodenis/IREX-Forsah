import {IUserHome} from "app/shared/model/user.model";

export interface IRadarChartsModel {
  loading: boolean;
  radarData: any;
  errorMessage: string | null;
}

export const initialState: IRadarChartsModel = {
  loading: false,
  errorMessage: null,
  radarData: [],
};


export interface IBarChartsModel {
  loading: boolean;
  barChartData: any;
  errorMessage: string | null;
}

