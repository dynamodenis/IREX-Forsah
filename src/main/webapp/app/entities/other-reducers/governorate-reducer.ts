import axios from 'axios';
import { createAsyncThunk, isFulfilled, isPending } from '@reduxjs/toolkit';
import { ASC } from 'app/shared/util/pagination.constants';
import { IQueryParams, createEntitySlice, EntityState, serializeAxiosError } from 'app/shared/reducers/reducer.utils';
import { IGovernorate, defaultValue } from 'app/shared/model/governorate.model';

const initialState: EntityState<IGovernorate> = {
  loading: false,
  errorMessage: null,
  entities: [],
  entity: defaultValue,
  updating: false,
  updateSuccess: false,
};

const apiUrl = 'api/governorates';

// Actions

export const getEntities = createAsyncThunk('governorate/fetch_entity_list', async (regionId: string | number) => {
  const requestUrl = `${apiUrl}/all-by-region/${regionId}`;
  return axios.get<IGovernorate[]>(requestUrl);
});

export const getEntity = createAsyncThunk('governorate/fetch_entity',
  async (id: string | number) => {
    const requestUrl = `${apiUrl}/${id}`;
    return axios.get<IGovernorate>(requestUrl);
  },
  { serializeError: serializeAxiosError },
);



// slice

export const GovernorateSlice = createEntitySlice({
  name: 'governorate',
  initialState,
  extraReducers(builder) {
    builder
      .addCase(getEntity.fulfilled, (state, action) => {
        state.loading = false;
        state.entity = action.payload.data;
      })
      .addMatcher(isFulfilled(getEntities), (state, action) => {
        return {
          ...state,
          loading: false,
          entities: action.payload.data,
        };
      })
      .addMatcher(isPending(getEntities, getEntity), state => {
        state.errorMessage = null;
        state.updateSuccess = false;
        state.loading = true;
      });
  },
});

export const { reset } = GovernorateSlice.actions;

// Reducer
export default GovernorateSlice.reducer;
