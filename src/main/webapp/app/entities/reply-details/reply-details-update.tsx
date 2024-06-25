import React, { useState, useEffect } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, FormText } from 'reactstrap';
import { isNumber, Translate, translate, ValidatedField, ValidatedForm } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { convertDateTimeFromServer, convertDateTimeToServer, displayDefaultDateTime } from 'app/shared/util/date-utils';
import { mapIdList } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { IReply } from 'app/shared/model/reply.model';
import { getEntities as getReplies } from 'app/entities/reply/reply.reducer';
import { IQuestion } from 'app/shared/model/question.model';
import { getEntities as getQuestions } from 'app/entities/question/question.reducer';
import { IReplyDetails } from 'app/shared/model/reply-details.model';
import { getEntity, updateEntity, createEntity, reset } from './reply-details.reducer';
import { truncateString } from 'app/shared/util/string-utils';


export const ReplyDetailsUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const { id } = useParams<'id'>();
  const isNew = id === undefined;

  const replies = useAppSelector(state => state.reply.entities);
  const questions = useAppSelector(state => state.question.entities);
  const replyDetailsEntity = useAppSelector(state => state.replyDetails.entity);
  const loading = useAppSelector(state => state.replyDetails.loading);
  const updating = useAppSelector(state => state.replyDetails.updating);
  const updateSuccess = useAppSelector(state => state.replyDetails.updateSuccess);

  const handleClose = () => {
    navigate('/reply-details');
  };

  useEffect(() => {
    if (isNew) {
      dispatch(reset());
    } else {
      dispatch(getEntity(id));
    }

    dispatch(getReplies({}));
    dispatch(getQuestions({}));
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
      ...replyDetailsEntity,
      ...values,
      reply: replies.find(it => it.id.toString() === values.reply.toString()),
      question: questions.find(it => it.id.toString() === values.question.toString()),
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
          ...replyDetailsEntity,
          reply: replyDetailsEntity?.reply?.id,
          question: replyDetailsEntity?.question?.id,
        };

  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 id="irexForsahApp.replyDetails.home.createOrEditLabel" data-cy="ReplyDetailsCreateUpdateHeading">
            <Translate contentKey="irexForsahApp.replyDetails.home.createOrEditLabel">Create or edit a ReplyDetails</Translate>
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
                  id="reply-details-id"
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}
              <ValidatedField
                label={translate('irexForsahApp.replyDetails.replyTxt')}
                id="reply-details-replyTxt"
                name="replyTxt"
                data-cy="replyTxt"
                type="text"
              />
              <ValidatedField
                label={translate('irexForsahApp.replyDetails.questionXPath')}
                id="reply-details-questionXPath"
                name="questionXPath"
                data-cy="questionXPath"
                type="text"
              />
              <ValidatedField
                id="reply-details-reply"
                name="reply"
                data-cy="reply"
                label={translate('irexForsahApp.replyDetails.reply')}
                type="select"
              >
                {replies
                  ? replies.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <ValidatedField
                id="reply-details-question"
                name="question"
                data-cy="question"
                label={translate('irexForsahApp.replyDetails.question')}
                type="select"
              >
                {questions
                  ? questions.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {truncateString(otherEntity.question, 120)}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <Button tag={Link} id="cancel-save" data-cy="entityCreateCancelButton" to="/reply-details" replace color="info">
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

export default ReplyDetailsUpdate;
