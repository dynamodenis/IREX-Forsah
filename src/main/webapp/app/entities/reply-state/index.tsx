import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import ReplyState from './reply-state';
import ReplyStateDetail from './reply-state-detail';
import ReplyStateUpdate from './reply-state-update';
import ReplyStateDeleteDialog from './reply-state-delete-dialog';

const ReplyStateRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<ReplyState />} />
    <Route path="new" element={<ReplyStateUpdate />} />
    <Route path=":id">
      <Route index element={<ReplyStateDetail />} />
      <Route path="edit" element={<ReplyStateUpdate />} />
      <Route path="delete" element={<ReplyStateDeleteDialog />} />
    </Route>
  </ErrorBoundaryRoutes>
);

export default ReplyStateRoutes;
