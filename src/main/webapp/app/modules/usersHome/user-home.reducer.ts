import axios from 'axios';
import {serializeAxiosError, UserHomeState} from "app/shared/reducers/reducer.utils";
import {IUser, IUserHome} from "app/shared/model/user.model";
import {createAsyncThunk, createSlice, isFulfilled, isPending, isRejected} from '@reduxjs/toolkit';
import Survey from "app/entities/survey";

const initialState: UserHomeState<IUserHome> = {
  loading: false,
  errorMessage: null,
  surveys: [],
  tempEditLink: '',
  loadingLink: false,
  linkSuccess: false
};

const apiUrl = 'api/surveys/usersSurveys';
const apiRepliesUrl = 'api/replies';


export const getUserSurveys = createAsyncThunk(
  'usersHome/fetch_user_surveys',
  async (login: string) => {
    const requestUrl = `${apiUrl}/${login}`;
    return axios.get<IUserHome>(requestUrl);
  },
  {serializeError: serializeAxiosError},
);

export const getTempEditLink = createAsyncThunk<string, {surveyKoboId: string, replyKoboId: number}>(
  'usersHome/fetchTempEditLink',
  async ({surveyKoboId, replyKoboId}) => {
    const requestUrl = `${apiRepliesUrl}/temp-edit-link/${replyKoboId}/${surveyKoboId}`;
    const response = await axios.get<string>(requestUrl);
    return response.data;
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
      })
      
      // getTempViewLink
      .addCase(getTempEditLink.fulfilled, (state, action) => {
        state.loadingLink = false;
        state.linkSuccess = true;
        state.tempEditLink = action.payload;
      })
      .addCase(getTempEditLink.pending, state => {
        state.tempEditLink = '';
        state.linkSuccess = false;
        state.loadingLink = true;
      })
      .addCase(getTempEditLink.rejected, (state, action) => {
        state.tempEditLink = '';
        state.loadingLink = false;
        state.linkSuccess = false;
        state.errorMessage = action.error.message;
      })
      ;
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
