import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col } from 'reactstrap';
import { Translate, TextFormat } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { APP_DATE_FORMAT, APP_LOCAL_DATE_FORMAT } from 'app/config/constants';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './reply.reducer';

export const ReplyDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const replyEntity = useAppSelector(state => state.reply.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="replyDetailsHeading">
          <Translate contentKey="irexForsahApp.reply.detail.title">Reply</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{replyEntity.id}</dd>
          <dt>
            <span id="date">
              <Translate contentKey="irexForsahApp.reply.date">Date</Translate>
            </span>
          </dt>
          <dd>{replyEntity.date ? <TextFormat value={replyEntity.date} type="date" format={APP_LOCAL_DATE_FORMAT} /> : null}</dd>
          <dt>
            <span id="reviewDate">
              <Translate contentKey="irexForsahApp.reply.reviewDate">Review Date</Translate>
            </span>
          </dt>
          <dd>
            {replyEntity.reviewDate ? <TextFormat value={replyEntity.reviewDate} type="date" format={APP_LOCAL_DATE_FORMAT} /> : null}
          </dd>
          <dt>
            <span id="reviewComment">
              <Translate contentKey="irexForsahApp.reply.reviewComment">Review Comment</Translate>
            </span>
          </dt>
          <dd>{replyEntity.reviewComment}</dd>
          <dt>
            <span id="locatorId">
              <Translate contentKey="irexForsahApp.reply.locatorId">Locator Id</Translate>
            </span>
          </dt>
          <dd>{replyEntity.locatorId}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.reply.survey">Survey</Translate>
          </dt>
          <dd>{replyEntity.survey ? replyEntity.survey.name : ''}</dd>
          {/* <dt>
            <Translate contentKey="irexForsahApp.reply.authorUser">Author User</Translate>
          </dt>
          <dd>{replyEntity.authorUser ? replyEntity.authorUser.id : ''}</dd> */}
          <dt>
            <Translate contentKey="irexForsahApp.reply.reviewUser">Review User</Translate>
          </dt>
          <dd>{replyEntity.reviewUser ? replyEntity.reviewUser.firstName + ' ' + replyEntity.reviewUser.lastName : ''}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.reply.submitterUser">Submitter User</Translate>
          </dt>
          <dd>{replyEntity.submitterUser ? replyEntity.submitterUser.firstName + ' ' + replyEntity.submitterUser.lastName : ''}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.reply.institution">Institution</Translate>
          </dt>
          <dd>{replyEntity.institution ? replyEntity.institution.name : ''}</dd>
        </dl>
        <Button tag={Link} to="/reply" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        {/* &nbsp;
        <Button tag={Link} to={`/reply/${replyEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button> */}
      </Col>
    </Row>
  );
};

export default ReplyDetail;
