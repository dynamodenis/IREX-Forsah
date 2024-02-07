import React, { useState, useEffect } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, FormText } from 'reactstrap';
import { isNumber, Translate, translate, ValidatedField, ValidatedForm } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { convertDateTimeFromServer, convertDateTimeToServer, displayDefaultDateTime } from 'app/shared/util/date-utils';
import { mapIdList } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { ISurvey } from 'app/shared/model/survey.model';
import { getEntities as getSurveys } from 'app/entities/survey/survey.reducer';
import { IReplyState } from 'app/shared/model/reply-state.model';
import { getEntities as getReplyStates } from 'app/entities/reply-state/reply-state.reducer';
import { IApplicationUser } from 'app/shared/model/application-user.model';
import { getEntities as getApplicationUsers } from 'app/entities/application-user/application-user.reducer';
import { IReply } from 'app/shared/model/reply.model';
import { getEntity, updateEntity, createEntity, reset } from './reply.reducer';

export const ReplyUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const { id } = useParams<'id'>();
  const isNew = id === undefined;

  const surveys = useAppSelector(state => state.survey.entities);
  const replyStates = useAppSelector(state => state.replyState.entities);
  const applicationUsers = useAppSelector(state => state.applicationUser.entities);
  const replyEntity = useAppSelector(state => state.reply.entity);
  const loading = useAppSelector(state => state.reply.loading);
  const updating = useAppSelector(state => state.reply.updating);
  const updateSuccess = useAppSelector(state => state.reply.updateSuccess);

  const handleClose = () => {
    navigate('/reply');
  };

  useEffect(() => {
    if (isNew) {
      dispatch(reset());
    } else {
      dispatch(getEntity(id));
    }

    dispatch(getSurveys({}));
    dispatch(getReplyStates({}));
    dispatch(getApplicationUsers({}));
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

    const entity = {
      ...replyEntity,
      ...values,
      survey: surveys.find(it => it.id.toString() === values.survey.toString()),
      state: replyStates.find(it => it.id.toString() === values.state.toString()),
      authorUser: applicationUsers.find(it => it.id.toString() === values.authorUser.toString()),
      reviewUser: applicationUsers.find(it => it.id.toString() === values.reviewUser.toString()),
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
          ...replyEntity,
          survey: replyEntity?.survey?.id,
          state: replyEntity?.state?.id,
          authorUser: replyEntity?.authorUser?.id,
          reviewUser: replyEntity?.reviewUser?.id,
        };

  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 id="irexForsahApp.reply.home.createOrEditLabel" data-cy="ReplyCreateUpdateHeading">
            <Translate contentKey="irexForsahApp.reply.home.createOrEditLabel">Create or edit a Reply</Translate>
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
                  id="reply-id"
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}
              <ValidatedField
                label={translate('irexForsahApp.reply.date')}
                id="reply-date"
                name="date"
                data-cy="date"
                type="date"
                validate={{
                  required: { value: true, message: translate('entity.validation.required') },
                }}
              />
              <ValidatedField
                label={translate('irexForsahApp.reply.reviewDate')}
                id="reply-reviewDate"
                name="reviewDate"
                data-cy="reviewDate"
                type="date"
              />
              <ValidatedField
                label={translate('irexForsahApp.reply.reviewComment')}
                id="reply-reviewComment"
                name="reviewComment"
                data-cy="reviewComment"
                type="text"
              />
              <ValidatedField
                id="reply-survey"
                name="survey"
                data-cy="survey"
                label={translate('irexForsahApp.reply.survey')}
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
              <ValidatedField id="reply-state" name="state" data-cy="state" label={translate('irexForsahApp.reply.state')} type="select">
                <option value="" key="0" />
                {replyStates
                  ? replyStates.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <ValidatedField
                id="reply-authorUser"
                name="authorUser"
                data-cy="authorUser"
                label={translate('irexForsahApp.reply.authorUser')}
                type="select"
              >
                <option value="" key="0" />
                {applicationUsers
                  ? applicationUsers.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <ValidatedField
                id="reply-reviewUser"
                name="reviewUser"
                data-cy="reviewUser"
                label={translate('irexForsahApp.reply.reviewUser')}
                type="select"
              >
                <option value="" key="0" />
                {applicationUsers
                  ? applicationUsers.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <Button tag={Link} id="cancel-save" data-cy="entityCreateCancelButton" to="/reply" replace color="info">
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

export default ReplyUpdate;
