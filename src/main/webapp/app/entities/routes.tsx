import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import ReplyState from './reply-state';
import Survey from './survey';
import Question from './question';
import Reply from './reply';
import ReplyDetails from './reply-details';
import ApplicationUser from './application-user';
import Institution from './institution';
import SurveyVersion from './survey-version';
import Indicator from './indicator';
import ReplyAttachment from './reply-attachment';
import QuestionOption from './question-option';
/* jhipster-needle-add-route-import - JHipster will add routes here */

export default () => {
  return (
    <div>
      <ErrorBoundaryRoutes>
        {/* prettier-ignore */}
        <Route path="reply-state/*" element={<ReplyState />} />
        <Route path="survey/*" element={<Survey />} />
        <Route path="question/*" element={<Question />} />
        <Route path="reply/*" element={<Reply />} />
        <Route path="reply-details/*" element={<ReplyDetails />} />
        <Route path="application-user/*" element={<ApplicationUser />} />
        <Route path="institution/*" element={<Institution />} />
        <Route path="survey-version/*" element={<SurveyVersion />} />
        <Route path="indicator/*" element={<Indicator />} />
        <Route path="reply-attachment/*" element={<ReplyAttachment />} />
        <Route path="question-option/*" element={<QuestionOption />} />
        {/* jhipster-needle-add-route-path - JHipster will add routes here */}
      </ErrorBoundaryRoutes>
    </div>
  );
};
