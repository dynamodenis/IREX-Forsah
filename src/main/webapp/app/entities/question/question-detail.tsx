import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, UncontrolledTooltip, Row, Col } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './question.reducer';

export const QuestionDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const questionEntity = useAppSelector(state => state.question.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="questionDetailsHeading">
          <Translate contentKey="irexForsahApp.question.detail.title">Question</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{questionEntity.id}</dd>
          <dt>
            <span id="question">
              <Translate contentKey="irexForsahApp.question.question">Question</Translate>
            </span>
          </dt>
          <dd>{questionEntity.question}</dd>
          <dt>
            <span id="description">
              <Translate contentKey="irexForsahApp.question.description">Description</Translate>
            </span>
          </dt>
          <dd>{questionEntity.description}</dd>
          <dt>
            <span id="order">
              <Translate contentKey="irexForsahApp.question.order">Order</Translate>
            </span>
          </dt>
          <dd>{questionEntity.order}</dd>
          <dt>
            <span id="koboXPath">
              <Translate contentKey="irexForsahApp.question.koboXPath">Kobo X Path</Translate>
            </span>
            <UncontrolledTooltip target="koboXPath">
              <Translate contentKey="irexForsahApp.question.help.koboXPath" />
            </UncontrolledTooltip>
          </dt>
          <dd>{questionEntity.koboXPath}</dd>
          <dt>
            <span id="koboName">
              <Translate contentKey="irexForsahApp.question.koboName">Kobo Name</Translate>
            </span>
          </dt>
          <dd>{questionEntity.koboName}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.question.survey">Survey</Translate>
          </dt>
          <dd>{questionEntity.survey ? questionEntity.survey.id : ''}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.question.questionReplyType">Question Reply Type</Translate>
          </dt>
          <dd>{questionEntity.questionReplyType ? questionEntity.questionReplyType.id : ''}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.question.indicator">Indicator</Translate>
          </dt>
          <dd>{questionEntity.indicator ? questionEntity.indicator.id : ''}</dd>
        </dl>
        <Button tag={Link} to="/question" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        &nbsp;
        <Button tag={Link} to={`/question/${questionEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button>
      </Col>
    </Row>
  );
};

export default QuestionDetail;
