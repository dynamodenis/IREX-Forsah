import axios from 'axios';
import {serializeAxiosError, UserHomeState} from "app/shared/reducers/reducer.utils";
import {IUser, IUserHome} from "app/shared/model/user.model";
import {createAsyncThunk, createSlice, isFulfilled, isPending, isRejected} from '@reduxjs/toolkit';
import Survey from "app/entities/survey";

const initialState: UserHomeState<IUserHome> = {
  loading: false,
  errorMessage: null,
  surveys: []
};

const apiUrl = 'api/surveys/usersSurveys';


export const getUserSurveys = createAsyncThunk(
  'usersHome/fetch_user_surveys',
  async (login: string) => {
    const requestUrl = `${apiUrl}/${login}`;
    return axios.get<IUserHome>(requestUrl);
  },
  {serializeError: serializeAxiosError},
);

export const userHomeSlice = createSlice({
  extraReducers(builder) {
    builder
      .addCase(getUserSurveys.fulfilled, (state, action) => {
        state.loading = false;
        state.surveys = []; // clear the array
        state.surveys.push(action.payload.data);
      })
      .addCase(getUserSurveys.pending, state => {
        state.loading = true;
      })
      .addCase(getUserSurveys.rejected, (state, action) => {
        state.loading = false;
        state.errorMessage = action.error.message;
      });
  },
  initialState,
  name: 'userHome',
  reducers: {
    reset() {
      return initialState;
    },
  },
});

export default userHomeSlice.reducer;
