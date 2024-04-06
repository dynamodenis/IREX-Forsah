import React, { useEffect } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Button, Row, Col, Table, Badge, Alert, ButtonGroup } from 'reactstrap';
import { Translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faExternalLink } from '@fortawesome/free-solid-svg-icons';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity as getInstitutionEntity } from '../institution.reducer';
import { setInstitutionId, getEntitiesByInstitution } from './surveyToDo.reducer';

export const InstitutionSurveyToDoDetails = () => {
  const dispatch = useAppDispatch();

  //const { id } = useParams<'id'>();
  const { id, surveyToDoId } = useParams();

  // const statusColors = {
  //   pending: "warning",
  //   opened: "info",
  //   answered: "success"
  // };

  // useEffect(() => {
  //   dispatch(setInstitutionId(id));
  //   dispatch(getInstitutionEntity(id));    
  //   dispatch(getEntitiesByInstitution({ sort: "", institutionId: id }));
  // }, []);

  // const institutionEntity = useAppSelector(state => state.institution.entity);
  // const surveyToDoList = useAppSelector(state => state.surveyToDo.entities);
  // const loading = useAppSelector(state => state.surveyToDo.loading);


  return (
    <Row>
      <Col>
        <h2 data-cy="institutionDetailsHeading">

          ToDo Details

          <div className="d-flex justify-content-end">            
            <Link to={`/institution/${id}/survey-to-dos`} className="btn btn-secondary me-2" 
                id="jh-create-entity" data-cy="entityCreateButton">
              <FontAwesomeIcon icon="arrow-left" />{' '}
              <Translate contentKey="irexForsahApp.surveyToDos.buttons.back">Back</Translate>
            </Link>
          </div>

        </h2>

        <dl className="jh-entity-details">

          <div className="alert alert-warning">
            Under construction
          </div>    

        </dl>
      </Col>
    </Row>
  );
};

export default InstitutionSurveyToDoDetails;
