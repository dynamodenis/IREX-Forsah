import axios from 'axios';
import { createAsyncThunk, isFulfilled } from '@reduxjs/toolkit';
import { ASC } from 'app/shared/util/pagination.constants';
import { IQueryParams, createEntitySlice, EntityState, serializeAxiosError } from 'app/shared/reducers/reducer.utils';
import { IAccreditationBody, defaultValue } from 'app/shared/model/accreditationBody.model';

const initialState: EntityState<IAccreditationBody> = {
  loading: false,
  errorMessage: null,
  entities: [],
  entity: defaultValue,
  updating: false,
  updateSuccess: false,
};

const apiUrl = 'api/accreditation-bodies';

// Actions

export const getEntities = createAsyncThunk('accreditationBody/fetch_entity_list', async ({ sort }: IQueryParams) => {
  const requestUrl = `${apiUrl}?${sort ? `sort=${sort}&` : ''}cacheBuster=${new Date().getTime()}`;
  return axios.get<IAccreditationBody[]>(requestUrl);
});

export const getEntity = createAsyncThunk('accreditationBody/fetch_entity',
  async (id: string | number) => {
    const requestUrl = `${apiUrl}/${id}`;
    return axios.get<IAccreditationBody>(requestUrl);
  },
  { serializeError: serializeAxiosError },
);



// slice

export const AccreditacionBodySlice = createEntitySlice({
  name: 'accreditationBody',
  initialState,
  extraReducers(builder) {
    builder
      .addCase(getEntity.fulfilled, (state, action) => {
        state.loading = false;
        state.entity = action.payload.data;
      })
      .addMatcher(isFulfilled(getEntities), (state, action) => {
        const { data } = action.payload;

        return {
          ...state,
          loading: false,
          entities: data.sort((a, b) => {
            if (!action.meta?.arg?.sort) {
              return 1;
            }
            const order = action.meta.arg.sort.split(',')[1];
            const predicate = action.meta.arg.sort.split(',')[0];
            return order === ASC ? (a[predicate] < b[predicate] ? -1 : 1) : b[predicate] < a[predicate] ? -1 : 1;
          }),
        };
      });
  },
});

export const { reset } = AccreditacionBodySlice.actions;

// Reducer
export default AccreditacionBodySlice.reducer;
