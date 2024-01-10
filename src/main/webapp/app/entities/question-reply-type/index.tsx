import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import QuestionReplyType from './question-reply-type';
import QuestionReplyTypeDetail from './question-reply-type-detail';
import QuestionReplyTypeUpdate from './question-reply-type-update';
import QuestionReplyTypeDeleteDialog from './question-reply-type-delete-dialog';

const QuestionReplyTypeRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<QuestionReplyType />} />
    <Route path="new" element={<QuestionReplyTypeUpdate />} />
    <Route path=":id">
      <Route index element={<QuestionReplyTypeDetail />} />
      <Route path="edit" element={<QuestionReplyTypeUpdate />} />
      <Route path="delete" element={<QuestionReplyTypeDeleteDialog />} />
    </Route>
  </ErrorBoundaryRoutes>
);

export default QuestionReplyTypeRoutes;
