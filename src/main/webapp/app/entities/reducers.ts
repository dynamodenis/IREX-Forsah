import replyState from 'app/entities/reply-state/reply-state.reducer';
import questionReplyType from 'app/entities/question-reply-type/question-reply-type.reducer';
import survey from 'app/entities/survey/survey.reducer';
import question from 'app/entities/question/question.reducer';
import questionPossibleValue from 'app/entities/question-possible-value/question-possible-value.reducer';
import reply from 'app/entities/reply/reply.reducer';
import replyDetails from 'app/entities/reply-details/reply-details.reducer';
import applicationUser from 'app/entities/application-user/application-user.reducer';
import institution from 'app/entities/institution/institution.reducer';
import surveyVersion from 'app/entities/survey-version/survey-version.reducer';
import indicator from 'app/entities/indicator/indicator.reducer';
/* jhipster-needle-add-reducer-import - JHipster will add reducer here */

const entitiesReducers = {
  replyState,
  questionReplyType,
  survey,
  question,
  questionPossibleValue,
  reply,
  replyDetails,
  applicationUser,
  institution,
  surveyVersion,
  indicator,
  /* jhipster-needle-add-reducer-combine - JHipster will add reducer here */
};

export default entitiesReducers;
