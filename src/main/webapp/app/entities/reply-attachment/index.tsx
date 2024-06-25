import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import ReplyAttachment from './reply-attachment';
import ReplyAttachmentDetail from './reply-attachment-detail';
import ReplyAttachmentUpdate from './reply-attachment-update';
import ReplyAttachmentDeleteDialog from './reply-attachment-delete-dialog';

const ReplyAttachmentRoutes = () => (
  <ErrorBoundaryRoutes>
    <Route index element={<ReplyAttachment />} />
    {/* <Route path="new" element={<ReplyAttachmentUpdate />} /> */}
    <Route path=":id">
      <Route index element={<ReplyAttachmentDetail />} />
      {/* <Route path="edit" element={<ReplyAttachmentUpdate />} /> */}
      <Route path="delete" element={<ReplyAttachmentDeleteDialog />} />
    </Route>
  </ErrorBoundaryRoutes>
);

export default ReplyAttachmentRoutes;
