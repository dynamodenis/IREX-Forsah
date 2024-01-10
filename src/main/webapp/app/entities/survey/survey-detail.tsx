import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, UncontrolledTooltip, Row, Col } from 'reactstrap';
import { Translate, TextFormat } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { APP_DATE_FORMAT, APP_LOCAL_DATE_FORMAT } from 'app/config/constants';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './survey.reducer';

export const SurveyDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const surveyEntity = useAppSelector(state => state.survey.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="surveyDetailsHeading">
          <Translate contentKey="irexForsahApp.survey.detail.title">Survey</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{surveyEntity.id}</dd>
          <dt>
            <span id="code">
              <Translate contentKey="irexForsahApp.survey.code">Code</Translate>
            </span>
            <UncontrolledTooltip target="code">
              <Translate contentKey="irexForsahApp.survey.help.code" />
            </UncontrolledTooltip>
          </dt>
          <dd>{surveyEntity.code}</dd>
          <dt>
            <span id="version">
              <Translate contentKey="irexForsahApp.survey.version">Version</Translate>
            </span>
          </dt>
          <dd>{surveyEntity.version}</dd>
          <dt>
            <span id="versionDate">
              <Translate contentKey="irexForsahApp.survey.versionDate">Version Date</Translate>
            </span>
          </dt>
          <dd>
            {surveyEntity.versionDate ? <TextFormat value={surveyEntity.versionDate} type="date" format={APP_LOCAL_DATE_FORMAT} /> : null}
          </dd>
        </dl>
        <Button tag={Link} to="/survey" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        &nbsp;
        <Button tag={Link} to={`/survey/${surveyEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button>
      </Col>
    </Row>
  );
};

export default SurveyDetail;
