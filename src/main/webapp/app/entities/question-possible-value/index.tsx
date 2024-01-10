import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import QuestionPossibleValue from './question-possible-value';
import QuestionPossibleValueDetail from './question-possible-value-detail';
import QuestionPossibleValueUpdate from './question-possible-value-update';
import QuestionPossibleValueDeleteDialog from './question-possible-value-delete-dialog';

const QuestionPossibleValueRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<QuestionPossibleValue />} />
    <Route path="new" element={<QuestionPossibleValueUpdate />} />
    <Route path=":id">
      <Route index element={<QuestionPossibleValueDetail />} />
      <Route path="edit" element={<QuestionPossibleValueUpdate />} />
      <Route path="delete" element={<QuestionPossibleValueDeleteDialog />} />
    </Route>
  </ErrorBoundaryRoutes>
);

export default QuestionPossibleValueRoutes;
