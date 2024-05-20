import axios from 'axios';
import {createAsyncThunk, createSlice, isFulfilled, isPending, isRejected} from '@reduxjs/toolkit';
import {IChartsModel} from "app/shared/model/charts.model";



const initialState: IChartsModel = {
  loading: false,
  errorMessage: null,
  radarData: [],
  barChartData: [],
}

const radarUrl = 'api/charts/radar';

export const getRadarData = createAsyncThunk(
  'charts/fetch_radar_data',
  async () => {
    const requestUrl = radarUrl;
    const data = {
      "test": "test"
    };
    return axios.post<IChartsModel>(requestUrl, data);
  }
);

export const getBarChartData = createAsyncThunk(
  'charts/fetch_barchart_data',
  async () => {
    const requestUrl = '/api/charts/barchart';
    const data = {
      "test": "test"
    };
    return axios.post(requestUrl, data);
  }
);

export const chartsSlice = createSlice({
  extraReducers(builder) {
    builder
      .addCase(getRadarData.fulfilled, (state, action) => {
        state.loading = false;
        state.radarData = [];
        state.radarData = action.payload.data;
      })
      .addCase(getRadarData.pending, state => {
        state.loading = true;
      })
      .addCase(getRadarData.rejected, (state, action) => {
        state.loading = false;
        state.errorMessage = action.error.message;
      });
  },
  initialState,
  name: 'visualization',
  reducers: {
    reset() {
      return initialState;
    },
  },
});

export default chartsSlice.reducer;
