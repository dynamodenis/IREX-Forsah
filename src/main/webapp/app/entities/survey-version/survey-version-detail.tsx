import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col } from 'reactstrap';
import { Translate, TextFormat } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { APP_DATE_FORMAT, APP_LOCAL_DATE_FORMAT } from 'app/config/constants';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity } from './survey-version.reducer';

export const SurveyVersionDetail = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  useEffect(() => {
    dispatch(getEntity(id));
  }, []);

  const surveyVersionEntity = useAppSelector(state => state.surveyVersion.entity);
  return (
    <Row>
      <Col md="8">
        <h2 data-cy="surveyVersionDetailsHeading">
          <Translate contentKey="irexForsahApp.surveyVersion.detail.title">SurveyVersion</Translate>
        </h2>
        <dl className="jh-entity-details">
          <dt>
            <span id="id">
              <Translate contentKey="global.field.id">ID</Translate>
            </span>
          </dt>
          <dd>{surveyVersionEntity.id}</dd>
          <dt>
            <span id="version">
              <Translate contentKey="irexForsahApp.surveyVersion.version">Version</Translate>
            </span>
          </dt>
          <dd>{surveyVersionEntity.version}</dd>
          <dt>
            <span id="versionDate">
              <Translate contentKey="irexForsahApp.surveyVersion.versionDate">Version Date</Translate>
            </span>
          </dt>
          <dd>
            {surveyVersionEntity.versionDate ? (
              <TextFormat value={surveyVersionEntity.versionDate} type="date" format={APP_LOCAL_DATE_FORMAT} />
            ) : null}
          </dd>
          <dt>
            <Translate contentKey="irexForsahApp.surveyVersion.survey">Survey</Translate>
          </dt>
          <dd>{surveyVersionEntity.survey ? surveyVersionEntity.survey.name : ''}</dd>
        </dl>
        <Button tag={Link} to="/survey-version" replace color="info" data-cy="entityDetailsBackButton">
          <FontAwesomeIcon icon="arrow-left" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.back">Back</Translate>
          </span>
        </Button>
        &nbsp;
        {/* <Button tag={Link} to={`/survey-version/${surveyVersionEntity.id}/edit`} replace color="primary">
          <FontAwesomeIcon icon="pencil-alt" />{' '}
          <span className="d-none d-md-inline">
            <Translate contentKey="entity.action.edit">Edit</Translate>
          </span>
        </Button> */}
      </Col>
    </Row>
  );
};

export default SurveyVersionDetail;
