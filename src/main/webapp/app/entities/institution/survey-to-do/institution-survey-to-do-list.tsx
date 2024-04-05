import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col, Table, Badge, Alert, ButtonGroup } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faExternalLink } from '@fortawesome/free-solid-svg-icons';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity as getInstitutionEntity } from '../institution.reducer';
import { setInstitutionId, getEntitiesByInstitution } from './surveyToDo.reducer';

export const InstitutionSurveyToDoList = () => {
  const dispatch = useAppDispatch();

  const { id } = useParams<'id'>();

  const statusColors = {
    pending: "warning",
    opened: "info",
    answered: "success"
  };

  useEffect(() => {
    dispatch(setInstitutionId(id));
    dispatch(getInstitutionEntity(id));    
    dispatch(getEntitiesByInstitution({ sort: "", institutionId: id }));
  }, []);

  const institutionEntity = useAppSelector(state => state.institution.entity);
  const surveyToDoList = useAppSelector(state => state.surveyToDo.entities);
  const loading = useAppSelector(state => state.surveyToDo.loading);

  const handleSyncList = () => {
    dispatch(getEntitiesByInstitution({ sort: "", institutionId: id }));
  };

  return (
    <Row>
      <Col>
        <h2 data-cy="institutionDetailsHeading">

          <Translate contentKey="irexForsahApp.surveyToDos.listView.title">List</Translate> {' '}
          <em>'{institutionEntity.name}'</em>

            <div className="d-flex justify-content-end">
            <Button className="me-2" color="info" onClick={handleSyncList} disabled={loading}>
              <FontAwesomeIcon icon="sync" spin={loading} />{' '}
              <Translate contentKey="irexForsahApp.institution.home.refreshListLabel">Refresh List</Translate>
            </Button>
            <Link to={`/institution/${institutionEntity.id}/survey-to-dos/new`} className="btn btn-primary jh-create-entity me-2" 
                id="jh-create-entity" data-cy="entityCreateButton">
              <FontAwesomeIcon icon="plus" />
              &nbsp;
              <Translate contentKey="irexForsahApp.surveyToDos.buttons.createNew">Create new Survey ToDo</Translate>
            </Link>
            <Link to={`/institution/${institutionEntity.id}`} className="btn btn-secondary pad-t-15 me-2" 
                id="jh-create-entity" data-cy="entityCreateButton">
              <FontAwesomeIcon icon="arrow-left" />{' '}
              <Translate contentKey="irexForsahApp.surveyToDos.buttons.backInstitution">Back to Institution</Translate>
            </Link>
            <Link to='/institution' className="btn btn-secondary pad-t-15" 
                id="jh-create-entity" data-cy="entityCreateButton">
              <FontAwesomeIcon icon="arrow-left" />{' '}
              <Translate contentKey="irexForsahApp.surveyToDos.buttons.backList">Back to List</Translate>
            </Link>
          </div>
        </h2>

        <dl className="jh-entity-details">

        {surveyToDoList && surveyToDoList.length > 0 ? (
          <Col>
            {surveyToDoList.map((surveyToDo, i) => (
              <Alert color={i % 2 === 0 ? "dark" : "secondary"}>
                <Row>
                  <Col md="9">
                    <div>
                      <Badge color={statusColors[surveyToDo.status] || "default"}>
                        {surveyToDo.status}
                      </Badge> &nbsp;
                        <strong>{surveyToDo.survey.name}</strong>
                      </div>
                      <br />

                      <div>
                        <Badge color="secondary" pill> Locator: {surveyToDo.locatorId} </Badge> &nbsp;
                        <em>{surveyToDo.comment}</em>
                      </div>
                  </Col>
                  <Col md="3" className="text-end">
                    <ButtonGroup>
                      <Button tag={Link} to={`/institution/${institutionEntity.id}/survey-to-dos/${surveyToDo.id}`} color="info" size="sm" data-cy="entityEditButton">
                        <FontAwesomeIcon icon="eye" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.view">View</Translate>
                        </span>
                      </Button>

                      <Button tag={Link} to={`/institution/${institutionEntity.id}/survey-to-dos/${surveyToDo.id}/edit`} color="info" size="sm" data-cy="entityEditButton">
                        <FontAwesomeIcon icon="pencil-alt" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.edit">Edit</Translate>
                        </span>
                      </Button>

                      <Button color="secondary" size="sm" data-cy="entityViewButton" onClick={() => window.open(`${surveyToDo.link}`, '_blank')}>
                      <FontAwesomeIcon icon={faExternalLink} />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="irexForsahApp.surveyToDos.buttons.goToSurvey">Go to survey</Translate>
                        </span>
                      </Button>
                    </ButtonGroup>
                    
                  </Col>
                </Row>
              </Alert>
            ))}
        </Col>
        ) : (
          <div className="alert alert-warning">
            <Translate contentKey="irexForsahApp.surveyToDos.listView.notFound">No Survey To Dos found</Translate>
          </div>
        )}    

      </dl>
      </Col>
    </Row>
  );
};

export default InstitutionSurveyToDoList;
