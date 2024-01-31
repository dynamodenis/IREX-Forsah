import React, { useState, useEffect } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, FormText, UncontrolledTooltip } from 'reactstrap';
import { isNumber, Translate, translate, ValidatedField, ValidatedForm } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { convertDateTimeFromServer, convertDateTimeToServer, displayDefaultDateTime } from 'app/shared/util/date-utils';
import { mapIdList } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { ISurvey } from 'app/shared/model/survey.model';
import { getEntities as getSurveys } from 'app/entities/survey/survey.reducer';
import { IQuestionReplyType } from 'app/shared/model/question-reply-type.model';
import { getEntities as getQuestionReplyTypes } from 'app/entities/question-reply-type/question-reply-type.reducer';
import { IIndicator } from 'app/shared/model/indicator.model';
import { getEntities as getIndicators } from 'app/entities/indicator/indicator.reducer';
import { IQuestion } from 'app/shared/model/question.model';
import { getEntity, updateEntity, createEntity, reset } from './question.reducer';

export const QuestionUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const { id } = useParams<'id'>();
  const isNew = id === undefined;

  const surveys = useAppSelector(state => state.survey.entities);
  const questionReplyTypes = useAppSelector(state => state.questionReplyType.entities);
  const indicators = useAppSelector(state => state.indicator.entities);
  const questionEntity = useAppSelector(state => state.question.entity);
  const loading = useAppSelector(state => state.question.loading);
  const updating = useAppSelector(state => state.question.updating);
  const updateSuccess = useAppSelector(state => state.question.updateSuccess);

  const handleClose = () => {
    navigate('/question');
  };

  useEffect(() => {
    if (isNew) {
      dispatch(reset());
    } else {
      dispatch(getEntity(id));
    }

    dispatch(getSurveys({}));
    dispatch(getQuestionReplyTypes({}));
    dispatch(getIndicators({}));
  }, []);

  useEffect(() => {
    if (updateSuccess) {
      handleClose();
    }
  }, [updateSuccess]);

  // eslint-disable-next-line complexity
  const saveEntity = values => {
    if (values.id !== undefined && typeof values.id !== 'number') {
      values.id = Number(values.id);
    }
    if (values.order !== undefined && typeof values.order !== 'number') {
      values.order = Number(values.order);
    }

    const entity = {
      ...questionEntity,
      ...values,
      survey: surveys.find(it => it.id.toString() === values.survey.toString()),
      questionReplyType: questionReplyTypes.find(it => it.id.toString() === values.questionReplyType.toString()),
      indicator: indicators.find(it => it.id.toString() === values.indicator.toString()),
    };

    if (isNew) {
      dispatch(createEntity(entity));
    } else {
      dispatch(updateEntity(entity));
    }
  };

  const defaultValues = () =>
    isNew
      ? {}
      : {
          ...questionEntity,
          survey: questionEntity?.survey?.id,
          questionReplyType: questionEntity?.questionReplyType?.id,
          indicator: questionEntity?.indicator?.id,
        };

  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 id="irexForsahApp.question.home.createOrEditLabel" data-cy="QuestionCreateUpdateHeading">
            <Translate contentKey="irexForsahApp.question.home.createOrEditLabel">Create or edit a Question</Translate>
          </h2>
        </Col>
      </Row>
      <Row className="justify-content-center">
        <Col md="8">
          {loading ? (
            <p>Loading...</p>
          ) : (
            <ValidatedForm defaultValues={defaultValues()} onSubmit={saveEntity}>
              {!isNew ? (
                <ValidatedField
                  name="id"
                  required
                  readOnly
                  id="question-id"
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}
              <ValidatedField
                label={translate('irexForsahApp.question.question')}
                id="question-question"
                name="question"
                data-cy="question"
                type="text"
                validate={{
                  required: { value: true, message: translate('entity.validation.required') },
                }}
              />
              <ValidatedField
                label={translate('irexForsahApp.question.description')}
                id="question-description"
                name="description"
                data-cy="description"
                type="text"
              />
              <ValidatedField
                label={translate('irexForsahApp.question.order')}
                id="question-order"
                name="order"
                data-cy="order"
                type="text"
              />
              <ValidatedField
                label={translate('irexForsahApp.question.koboXPath')}
                id="question-koboXPath"
                name="koboXPath"
                data-cy="koboXPath"
                type="text"
              />
              <UncontrolledTooltip target="koboXPathLabel">
                <Translate contentKey="irexForsahApp.question.help.koboXPath" />
              </UncontrolledTooltip>
              <ValidatedField
                label={translate('irexForsahApp.question.koboName')}
                id="question-koboName"
                name="koboName"
                data-cy="koboName"
                type="text"
              />
              <ValidatedField
                id="question-survey"
                name="survey"
                data-cy="survey"
                label={translate('irexForsahApp.question.survey')}
                type="select"
                required
              >
                <option value="" key="0" />
                {surveys
                  ? surveys.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <FormText>
                <Translate contentKey="entity.validation.required">This field is required.</Translate>
              </FormText>
              <ValidatedField
                id="question-questionReplyType"
                name="questionReplyType"
                data-cy="questionReplyType"
                label={translate('irexForsahApp.question.questionReplyType')}
                type="select"
              >
                <option value="" key="0" />
                {questionReplyTypes
                  ? questionReplyTypes.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <ValidatedField
                id="question-indicator"
                name="indicator"
                data-cy="indicator"
                label={translate('irexForsahApp.question.indicator')}
                type="select"
              >
                <option value="" key="0" />
                {indicators
                  ? indicators.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <Button tag={Link} id="cancel-save" data-cy="entityCreateCancelButton" to="/question" replace color="info">
                <FontAwesomeIcon icon="arrow-left" />
                &nbsp;
                <span className="d-none d-md-inline">
                  <Translate contentKey="entity.action.back">Back</Translate>
                </span>
              </Button>
              &nbsp;
              <Button color="primary" id="save-entity" data-cy="entityCreateSaveButton" type="submit" disabled={updating}>
                <FontAwesomeIcon icon="save" />
                &nbsp;
                <Translate contentKey="entity.action.save">Save</Translate>
              </Button>
            </ValidatedForm>
          )}
        </Col>
      </Row>
    </div>
  );
};

export default QuestionUpdate;
