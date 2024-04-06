import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import Institution from './institution';
import InstitutionDetail from './institution-detail';
import InstitutionUpdate from './institution-update';
import InstitutionDeleteDialog from './institution-delete-dialog';
import InstitutionSurveyToDoList from './survey-to-do/institution-survey-to-do-list';
import InstitutionSurveyToDoDetails from './survey-to-do/institution-survey-to-do-details';
import InstitutionSurveyToDoEdit from './survey-to-do/institution-survey-to-do-update';

const InstitutionRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<Institution />} />
    <Route path="new" element={<InstitutionUpdate />} />
    <Route path=":id">
      <Route index element={<InstitutionDetail />} />
      <Route path="edit" element={<InstitutionUpdate />} />
      <Route path="delete" element={<InstitutionDeleteDialog />} />
      <Route path="survey-to-dos">
        <Route index element={<InstitutionSurveyToDoList />} />
        <Route path="new" element={<InstitutionSurveyToDoEdit />} />
        <Route path=":surveyToDoId" element={<InstitutionSurveyToDoDetails />} />
        <Route path=":surveyToDoId/edit" element={<InstitutionSurveyToDoEdit />} />
      </Route>
    </Route>
  </ErrorBoundaryRoutes>
);

export default InstitutionRoutes;
