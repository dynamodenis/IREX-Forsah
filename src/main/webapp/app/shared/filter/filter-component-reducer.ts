import axios from 'axios';
import {serializeAxiosError, UserHomeState} from "app/shared/reducers/reducer.utils";
import {IUserHome} from "app/shared/model/user.model";
import {createAsyncThunk, createSlice} from '@reduxjs/toolkit';
import {IFilter} from "app/shared/model/forsah-filter.model";
import {getRadarData} from "app/modules/usersHome/viusalizations-reducer";

const filterState: IFilter = {
  loading: false,
  errorMessage: null,
  institution: [],
  years: [],
  loginName: null
}

export const getFilter = createAsyncThunk(
  'data/fetch',
  async () => {
    const response = await axios.get('api/data');
    return response.data;
  }
);

export const filterSlice = createSlice({
  extraReducers(builder) {
    builder
      .addCase(getFilter.fulfilled, (state, action) => {
        state.loading = false;
        state.institution = action.payload.institution;
        state.years = action.payload.years;
        state.loginName = action.payload.loginName;
      })
      .addCase(getFilter.pending, state => {
        state.loading = true;
      })
      .addCase(getFilter.rejected, (state, action) => {
        state.loading = false;
        state.errorMessage = action.error.message;
      });
  },
  initialState: filterState,
  name: 'filter',
  reducers: {
    reset() {
      return filterState;
    },
  },
});

export default filterSlice.reducer;
