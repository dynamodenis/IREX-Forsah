import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import ReplyDetails from './reply-details';
import ReplyDetailsDetail from './reply-details-detail';
import ReplyDetailsUpdate from './reply-details-update';
import ReplyDetailsDeleteDialog from './reply-details-delete-dialog';

const ReplyDetailsRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<ReplyDetails />} />
    {/* <Route path="new" element={<ReplyDetailsUpdate />} /> */}
    <Route path=":id">
      <Route index element={<ReplyDetailsDetail />} />
      {/* <Route path="edit" element={<ReplyDetailsUpdate />} /> */}
      <Route path="delete" element={<ReplyDetailsDeleteDialog />} />
    </Route>
  </ErrorBoundaryRoutes>
);

export default ReplyDetailsRoutes;
