import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faCheckSquare } from '@fortawesome/free-solid-svg-icons';

import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './institution.reducer';

export const InstitutionDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const institutionEntity = useAppSelector(state => state.institution.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="institutionDetailsHeading">
          <Translate contentKey="irexForsahApp.institution.detail.title">Institution</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{institutionEntity.id}</dd>
          <dt>
            <span id="name">
              <Translate contentKey="irexForsahApp.institution.name">Name</Translate>
            </span>
          </dt>
          <dd>{institutionEntity.name}</dd>
          <dt>
            <span id="comment">
              <Translate contentKey="irexForsahApp.institution.comment">Comment</Translate>
            </span>
          </dt>
          <dd>{institutionEntity.comment}</dd>
          <dt>
            <Translate contentKey="irexForsahApp.institution.user">User</Translate>
          </dt>
          <dd>
            {institutionEntity.users
              ? institutionEntity.users.map((val, i) => (
                  <span key={val.id}>
                    <a>{val.firstName} {val.lastName}</a>
                    {institutionEntity.users && i === institutionEntity.users.length - 1 ? '' : ', '}
                  </span>
                ))
              : null}
          </dd>
          <dt>
          <Button
            onClick={() => (window.location.href = `/institution/${institutionEntity.id}/survey-to-dos`)}
            color="secondary" size="sm" data-cy="entitySurveyToDosButton">
              
            <FontAwesomeIcon icon={faCheckSquare} /> {' '}
            <span className="d-none d-md-inline">
              <Translate contentKey="irexForsahApp.institution.buttonSurveyToDo">Survey ToDos</Translate>
            </span>
          </Button>
          </dt>
        </dl>
        <Button tag={Link} to="/institution" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        &nbsp;
        <Button tag={Link} to={`/institution/${institutionEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button>
      </Col>
    </Row>
  );
};

export default InstitutionDetail;
