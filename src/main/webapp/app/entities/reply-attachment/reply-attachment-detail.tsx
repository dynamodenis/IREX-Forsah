import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './reply-attachment.reducer';

export const ReplyAttachmentDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const replyAttachmentEntity = useAppSelector(state => state.replyAttachment.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="replyAttachmentDetailsHeading">
          <Translate contentKey="irexForsahApp.replyAttachment.detail.title">ReplyAttachment</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{replyAttachmentEntity.id}</dd>
          <dt>
            <span id="fileName">
              <Translate contentKey="irexForsahApp.replyAttachment.fileName">File Name</Translate>
            </span>
          </dt>
          <dd>{replyAttachmentEntity.fileName}</dd>
          <dt>
            <span id="url">
              <Translate contentKey="irexForsahApp.replyAttachment.url">Url</Translate>
            </span>
          </dt>
          <dd>
          <a target='_blank' href={`${replyAttachmentEntity.url}`} rel="noreferrer"> {replyAttachmentEntity.url} </a>
          </dd>
          <dt>
            <Translate contentKey="irexForsahApp.replyAttachment.reply">Reply</Translate>
          </dt>
          <dd>{replyAttachmentEntity.reply ? replyAttachmentEntity.reply.id : ''}</dd>
        </dl>
        <Button tag={Link} to="/reply-attachment" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        {/* &nbsp;
        <Button tag={Link} to={`/reply-attachment/${replyAttachmentEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button> */}
      </Col>
    </Row>
  );
};

export default ReplyAttachmentDetail;
