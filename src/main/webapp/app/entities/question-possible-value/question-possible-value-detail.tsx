import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './question-possible-value.reducer';

export const QuestionPossibleValueDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const questionPossibleValueEntity = useAppSelector(state => state.questionPossibleValue.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="questionPossibleValueDetailsHeading">
          <Translate contentKey="irexForsahApp.questionPossibleValue.detail.title">QuestionPossibleValue</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{questionPossibleValueEntity.id}</dd>
          <dt>
            <span id="value">
              <Translate contentKey="irexForsahApp.questionPossibleValue.value">Value</Translate>
            </span>
          </dt>
          <dd>{questionPossibleValueEntity.value}</dd>
          <dt>
            <span id="order">
              <Translate contentKey="irexForsahApp.questionPossibleValue.order">Order</Translate>
            </span>
          </dt>
          <dd>{questionPossibleValueEntity.order}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.questionPossibleValue.question">Question</Translate>
          </dt>
          <dd>{questionPossibleValueEntity.question ? questionPossibleValueEntity.question.id : ''}</dd>
        </dl>
        <Button tag={Link} to="/question-possible-value" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        &nbsp;
        <Button tag={Link} to={`/question-possible-value/${questionPossibleValueEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button>
      </Col>
    </Row>
  );
};

export default QuestionPossibleValueDetail;
