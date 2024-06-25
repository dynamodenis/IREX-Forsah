import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './reply-details.reducer';

export const ReplyDetailsDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const replyDetailsEntity = useAppSelector(state => state.replyDetails.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="replyDetailsDetailsHeading">
          <Translate contentKey="irexForsahApp.replyDetails.detail.title">ReplyDetails</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{replyDetailsEntity.id}</dd>
          <dt>
            <span id="replyTxt">
              <Translate contentKey="irexForsahApp.replyDetails.replyTxt">Reply Txt</Translate>
            </span>
          </dt>
          <dd>{replyDetailsEntity.replyTxt}</dd>
          <dt>
            <span id="questionXPath">
              <Translate contentKey="irexForsahApp.replyDetails.questionXPath">Question X Path</Translate>
            </span>
          </dt>
          <dd>{replyDetailsEntity.questionXPath}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.replyDetails.reply">Reply</Translate>
          </dt>
          <dd>{replyDetailsEntity.reply ? replyDetailsEntity.reply.id : ''}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.replyDetails.question">Question</Translate>
          </dt>
          <dd>{replyDetailsEntity.question ? replyDetailsEntity.question.question : ''}</dd>
        </dl>
        <Button tag={Link} to="/reply-details" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        {/* &nbsp;
        <Button tag={Link} to={`/reply-details/${replyDetailsEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button> */}
      </Col>
    </Row>
  );
};

export default ReplyDetailsDetail;
