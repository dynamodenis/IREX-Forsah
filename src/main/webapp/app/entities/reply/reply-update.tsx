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
import { IUser } from 'app/shared/model/user.model';
import { getUsers } from 'app/modules/administration/user-management/user-management.reducer';
import { IInstitution } from 'app/shared/model/institution.model';
import { getEntities as getInstitutions } from 'app/entities/institution/institution.reducer';
import { IReply } from 'app/shared/model/reply.model';
import { getEntity, updateEntity, createEntity, reset } from './reply.reducer';

export const ReplyUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const { id } = useParams<'id'>();
  const isNew = id === undefined;

  const surveys = useAppSelector(state => state.survey.entities);
  const users = useAppSelector(state => state.userManagement.users);
  const institutions = useAppSelector(state => state.institution.entities);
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
    dispatch(getUsers({}));
    dispatch(getInstitutions({}));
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
    if (values.locatorId !== undefined && typeof values.locatorId !== 'number') {
      values.locatorId = Number(values.locatorId);
    }

    const entity = {
      ...replyEntity,
      ...values,
      survey: surveys.find(it => it.id.toString() === values.survey.toString()),
      authorUser: users.find(it => it.id.toString() === values.authorUser.toString()),
      reviewUser: users.find(it => it.id.toString() === values.reviewUser.toString()),
      submitterUser: users.find(it => it.id.toString() === values.submitterUser.toString()),
      institution: institutions.find(it => it.id.toString() === values.institution.toString()),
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
          authorUser: replyEntity?.authorUser?.id,
          reviewUser: replyEntity?.reviewUser?.id,
          submitterUser: replyEntity?.submitterUser?.id,
          institution: replyEntity?.institution?.id,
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
                label={translate('irexForsahApp.reply.locatorId')}
                id="reply-locatorId"
                name="locatorId"
                data-cy="locatorId"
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
              <ValidatedField
                id="reply-authorUser"
                name="authorUser"
                data-cy="authorUser"
                label={translate('irexForsahApp.reply.authorUser')}
                type="select"
              >
                <option value="" key="0" />
                {users
                  ? users.map(otherEntity => (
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
                {users
                  ? users.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <ValidatedField
                id="reply-submitterUser"
                name="submitterUser"
                data-cy="submitterUser"
                label={translate('irexForsahApp.reply.submitterUser')}
                type="select"
              >
                <option value="" key="0" />
                {users
                  ? users.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <ValidatedField
                id="reply-institution"
                name="institution"
                data-cy="institution"
                label={translate('irexForsahApp.reply.institution')}
                type="select"
              >
                <option value="" key="0" />
                {institutions
                  ? institutions.map(otherEntity => (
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
