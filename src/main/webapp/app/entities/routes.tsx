import React from 'react';
import { Route } from 'react-router-dom';

import ErrorBoundaryRoutes from 'app/shared/error/error-boundary-routes';

import ReplyState from './reply-state';
import QuestionReplyType from './question-reply-type';
import Survey from './survey';
import Question from './question';
import QuestionPossibleValue from './question-possible-value';
import Reply from './reply';
import ReplyDetails from './reply-details';
import ApplicationUser from './application-user';
import Institution from './institution';
import SurveyVersion from './survey-version';
import Indicator from './indicator';
/* jhipster-needle-add-route-import - JHipster will add routes here */

export default () => {
  return (
    <div>
      <ErrorBoundaryRoutes>
        {/* prettier-ignore */}
        <Route path="reply-state/*" element={<ReplyState />} />
        <Route path="question-reply-type/*" element={<QuestionReplyType />} />
        <Route path="survey/*" element={<Survey />} />
        <Route path="question/*" element={<Question />} />
        <Route path="question-possible-value/*" element={<QuestionPossibleValue />} />
        <Route path="reply/*" element={<Reply />} />
        <Route path="reply-details/*" element={<ReplyDetails />} />
        <Route path="application-user/*" element={<ApplicationUser />} />
        <Route path="institution/*" element={<Institution />} />
        <Route path="survey-version/*" element={<SurveyVersion />} />
        <Route path="indicator/*" element={<Indicator />} />
        {/* jhipster-needle-add-route-path - JHipster will add routes here */}
      </ErrorBoundaryRoutes>
    </div>
  );
};
