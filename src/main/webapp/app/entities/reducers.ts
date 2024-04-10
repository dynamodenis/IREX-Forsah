import survey from 'app/entities/survey/survey.reducer';
import question from 'app/entities/question/question.reducer';
import reply from 'app/entities/reply/reply.reducer';
import replyDetails from 'app/entities/reply-details/reply-details.reducer';
import institution from 'app/entities/institution/institution.reducer';
import surveyVersion from 'app/entities/survey-version/survey-version.reducer';
import indicator from 'app/entities/indicator/indicator.reducer';
import replyAttachment from 'app/entities/reply-attachment/reply-attachment.reducer';
import questionOption from 'app/entities/question-option/question-option.reducer';
import surveyToDo from 'app/entities/institution/survey-to-do/surveyToDo.reducer';
import userHomeSlice from "app/modules/usersHome/user-home.reducer";
/* jhipster-needle-add-reducer-import - JHipster will add reducer here */

const entitiesReducers = {
  survey,
  question,
  reply,
  replyDetails,
  institution,
  surveyVersion,
  indicator,
  replyAttachment,
  questionOption,
  surveyToDo,
  userHomeSlice,
  /* jhipster-needle-add-reducer-combine - JHipster will add reducer here */
};

export default entitiesReducers;
