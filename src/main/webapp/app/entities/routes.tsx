import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import Survey from './survey';
import Institution from './institution';
import PrivateRoute from 'app/shared/auth/private-route';
import { AUTHORITIES } from 'app/config/constants';
/* jhipster-needle-add-route-import - JHipster will add routes here */

export default () => {
  return (
    <div>
      <ErrorBoundaryRoutes>
        {/* prettier-ignore */}
        <Route path="survey/*" element={
            <PrivateRoute hasAnyAuthorities={[AUTHORITIES.ADMIN, AUTHORITIES.IREX_ADMIN, AUTHORITIES.TVET_ADMIN]}>
              <Survey />
            </PrivateRoute>
          }
        />

        <Route path="institution/*" element={
            <PrivateRoute hasAnyAuthorities={[AUTHORITIES.ADMIN, AUTHORITIES.IREX_ADMIN, AUTHORITIES.TVET_ADMIN]}>
              <Institution />
            </PrivateRoute>
          }
        />

        {/* <Route path="question/*" element={<Question />} />
        <Route path="reply/*" element={<Reply />} />
        <Route path="reply-details/*" element={<ReplyDetails />} />
        <Route path="survey-version/*" element={<SurveyVersion />} />
        <Route path="indicator/*" element={<Indicator />} />
        <Route path="reply-attachment/*" element={<ReplyAttachment />} />
        <Route path="question-option/*" element={<QuestionOption />} /> */}
        {/* jhipster-needle-add-route-path - JHipster will add routes here */}
      </ErrorBoundaryRoutes>
    </div>
  );
};
