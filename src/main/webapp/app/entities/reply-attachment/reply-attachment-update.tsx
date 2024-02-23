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
import { IReplyAttachment } from 'app/shared/model/reply-attachment.model';
import { getEntity, updateEntity, createEntity, reset } from './reply-attachment.reducer';

export const ReplyAttachmentUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const { id } = useParams<'id'>();
  const isNew = id === undefined;

  const replies = useAppSelector(state => state.reply.entities);
  const replyAttachmentEntity = useAppSelector(state => state.replyAttachment.entity);
  const loading = useAppSelector(state => state.replyAttachment.loading);
  const updating = useAppSelector(state => state.replyAttachment.updating);
  const updateSuccess = useAppSelector(state => state.replyAttachment.updateSuccess);

  const handleClose = () => {
    navigate('/reply-attachment');
  };

  useEffect(() => {
    if (isNew) {
      dispatch(reset());
    } else {
      dispatch(getEntity(id));
    }

    dispatch(getReplies({}));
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
      ...replyAttachmentEntity,
      ...values,
      reply: replies.find(it => it.id.toString() === values.reply.toString()),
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
          ...replyAttachmentEntity,
          reply: replyAttachmentEntity?.reply?.id,
        };

  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 id="irexForsahApp.replyAttachment.home.createOrEditLabel" data-cy="ReplyAttachmentCreateUpdateHeading">
            <Translate contentKey="irexForsahApp.replyAttachment.home.createOrEditLabel">Create or edit a ReplyAttachment</Translate>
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
                  id="reply-attachment-id"
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}
              <ValidatedField
                label={translate('irexForsahApp.replyAttachment.fileName')}
                id="reply-attachment-fileName"
                name="fileName"
                data-cy="fileName"
                type="text"
              />
              <ValidatedField
                label={translate('irexForsahApp.replyAttachment.url')}
                id="reply-attachment-url"
                name="url"
                data-cy="url"
                type="text"
              />
              <ValidatedField
                id="reply-attachment-reply"
                name="reply"
                data-cy="reply"
                label={translate('irexForsahApp.replyAttachment.reply')}
                type="select"
              >
                <option value="" key="0" />
                {replies
                  ? replies.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.id}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <Button tag={Link} id="cancel-save" data-cy="entityCreateCancelButton" to="/reply-attachment" replace color="info">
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

export default ReplyAttachmentUpdate;
