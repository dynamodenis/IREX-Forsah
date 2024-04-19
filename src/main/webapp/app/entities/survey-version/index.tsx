import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import SurveyVersion from './survey-version';
import SurveyVersionDetail from './survey-version-detail';
import SurveyVersionUpdate from './survey-version-update';
import SurveyVersionDeleteDialog from './survey-version-delete-dialog';

const SurveyVersionRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<SurveyVersion />} />
    {/* <Route path="new" element={<SurveyVersionUpdate />} /> */}
    <Route path=":id">
      <Route index element={<SurveyVersionDetail />} />
      {/* <Route path="edit" element={<SurveyVersionUpdate />} /> */}
      <Route path="delete" element={<SurveyVersionDeleteDialog />} />
    </Route>
  </ErrorBoundaryRoutes>
);

export default SurveyVersionRoutes;
