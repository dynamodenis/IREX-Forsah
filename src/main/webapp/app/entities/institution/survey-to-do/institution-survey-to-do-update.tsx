import React, { useEffect, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, Table, Badge, Alert, ButtonGroup } from 'reactstrap';
import { Translate, ValidatedField, ValidatedForm, translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faEdit, faWarning } from '@fortawesome/free-solid-svg-icons';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity as getInstitutionEntity } from '../institution.reducer';
import { updateEntity, createEntity, getEntity, reset, getAllStates, getNewLocatorId, setInstitutionId } from './surveyToDo.reducer';

import { getEntitiesByInstitution as getSurveys } from 'app/entities/survey/survey.reducer';


export const InstitutionSurveyToDoEdit = () => {
  const dispatch = useAppDispatch();
  const navigate = useNavigate();

  const [locatorIdGenerated, setLocatorIdGenerated] = useState(false);
  const [institutionWithoutSurvey, setInstitutionWithoutSurvey] = useState(false);
  const [locatorId, setLocatorId] = useState(null);
  const [link, setLink] = useState('');
  const [surveySelLink, setSurveySelLink] = useState('');
  const [surveySelected, setSurveySelected] = useState(null);

  const { id, surveyToDoId } = useParams();
  const isNew = surveyToDoId === undefined;

  useEffect(() => {
    if (isNew) {
      dispatch(reset());

    } else {
      dispatch(getEntity(surveyToDoId));
      setLocatorIdGenerated(true);
    }

    dispatch(getInstitutionEntity(id));    
    dispatch(getAllStates());
    dispatch(getSurveys(id));
    dispatch(setInstitutionId(id));
  }, []);

  const institutionEntity = useAppSelector(state => state.institution.entity);
  const surveyToDoEntity = useAppSelector(state => state.surveyToDo.entity);
  const loading = useAppSelector(state => state.surveyToDo.loading);
  const updateSuccess = useAppSelector(state => state.surveyToDo.updateSuccess);
  const updating = useAppSelector(state => state.surveyToDo.updating);
  const states = useAppSelector(state => state.surveyToDo.toDoStates);
  const newLocatorIdCreated = useAppSelector(state => state.surveyToDo.newLocatorId);
  const surveys = useAppSelector(state => state.survey.entities);

  useEffect(() => {
    
    if (surveys && surveys.length > 0) {
      setInstitutionWithoutSurvey(false);
      if (isNew) {
        setSurveySelected(surveys[0]);
        setSurveySelLink(surveys[0].publicLink);
      } else {
        const surveyId = surveyToDoEntity.survey.id;
        const survey = surveys.find(s => s.id == surveyId);
        if (survey) {
          setSurveySelLink(survey.publicLink);
          setSurveySelected(survey);
        }
      }
    } else {
      setInstitutionWithoutSurvey(true);
    }
  }, [surveys]);

  useEffect(() => {
    if (newLocatorIdCreated !== null) {
      setLocatorIdGenerated(true);
      setLocatorId(newLocatorIdCreated);
      buildLink(newLocatorIdCreated);
    }
  }, [newLocatorIdCreated]);

  useEffect(() => {
    buildLink(null);
  }, [surveySelLink]);

  useEffect(() => {
    if (!isNew) {
      setLocatorId(surveyToDoEntity.locatorId);
      setLink(surveyToDoEntity.link);
      buildLink(surveyToDoEntity.locatorId);
    }
  }, [surveyToDoEntity]);

  useEffect(() => {
    if (updateSuccess) {
      handleClose();
    }
  }, [updateSuccess]);

  // eslint-disable-next-line complexity
  const saveEntity = values => {
    if (values.id !== undefined && typeof values.id !== 'number') {
      values.id = Number(values.id);
    }

    const entity = {
      ...surveyToDoEntity,
      ...values,
      institution: institutionEntity,
      link,
      locatorId,
      survey: surveySelected
    };

    if (isNew) {
      dispatch(createEntity(entity));
    } else {
      dispatch(updateEntity(entity));
    }
  };

  const handleClose = () => {
    navigate(`/institution/${id}/survey-to-dos`);
  };

  const defaultValues = () => isNew ? {} : { ...surveyToDoEntity };

  const generateNewLocatorId = () => {
    dispatch(getNewLocatorId());
  };

  const getLocatorIdFromPrevious = () => {
    
  };

  const handleLocatorIdEdition = () => {
    setLocatorIdGenerated(false);
  };

  const handleSurveyChange = event => {
    const surveyId = event.target.value;
    const survey = surveys.find(s => s.id == surveyId);
    setSurveySelLink(survey.publicLink);
    setSurveySelected(survey);
  };

  const buildLink = (pLocatorId: number | null) => {
    const mLocatorId = pLocatorId ? pLocatorId : locatorId;
    const newLink = surveySelLink + '/?&d[locatorId]=' + mLocatorId;
    setLink(newLink);
  }

  

  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 data-cy="SurveyToDoDetailsHeading">

            { isNew ? (
                <Translate contentKey="irexForsahApp.surveyToDos.editView.titleNew">Create a Survey To Do</Translate>
            ) : (
              <Translate contentKey="irexForsahApp.surveyToDos.editView.titleEdit">Edit a Survey To Do</Translate>
            )}

          </h2>
        </Col>
      </Row>

      <Row className="justify-content-center">
        <Col md="8">
        {loading ? (
            <p>Loading...</p>
          ) : (
            <ValidatedForm defaultValues={defaultValues()} onSubmit={saveEntity}>

              {!isNew ? (
                <ValidatedField
                  name="id"
                  required
                  readOnly
                  id="survey-to-do-id"
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}

              <ValidatedField label={translate('irexForsahApp.surveyToDos.editView.status')}
                id="survey-to-do-status" name="status" data-cy="status" type="select">
                  {states
                  ? states.map(state => (
                      <option value={state} key={state}>
                        {state}
                      </option>
                    ))
                  : null}
              </ValidatedField>

              <ValidatedField
                  name="institution"
                  required
                  readOnly
                  id="survey-to-do-institution"
                  label={translate('irexForsahApp.surveyToDos.editView.institution')}
                  value={institutionEntity.name}
                />

              
              {
                institutionWithoutSurvey ? (
                  <Alert color="warning"> 
                    <FontAwesomeIcon icon={faWarning} />{' '}
                    <Translate contentKey="irexForsahApp.surveyToDos.editView.noSurveyFound">No survey available</Translate>
                  </Alert>
                ) : (
                  <ValidatedField label={translate('irexForsahApp.surveyToDos.editView.survey')}
                    id="surveyToDo-survey" data-cy="survey" type="select" name="survey"
                    onChange={handleSurveyChange}>
                    {surveys
                      ? surveys.map(otherEntity => (
                          <option value={otherEntity.id} key={otherEntity.id}>
                            {otherEntity.name}
                          </option>
                        ))
                      : null}
                  </ValidatedField>
                )
              }

              <ValidatedField label={translate('irexForsahApp.surveyToDos.editView.comment')}
                id="surveyToDo-comment" name="comment" data-cy="comment" type="text" />

              <ValidatedField label={translate('irexForsahApp.surveyToDos.editView.link')}
                id="surveyToDo-link" name="link" data-cy="link" type="text" readOnly value={link} />

              <div className="mb-3">
                <label htmlFor="surveyToDo-localtorId" id="localtorIdLabel" className="form-label">
                <Translate contentKey="irexForsahApp.surveyToDos.editView.locatorId">Locator ID</Translate>
                </label>
                
                <Row>
                  {
                    isNew && locatorIdGenerated == false ? (
                      <div style={{paddingLeft: 0}}>
                        <Button className="me-2" color="info" onClick={generateNewLocatorId}>
                          <FontAwesomeIcon icon="sync" />{' '}
                          <Translate contentKey="irexForsahApp.surveyToDos.editView.bntNewLocatorId">Generate LocatorId</Translate>
                        </Button>

                        <Button className="me-2" color="info" onClick={getLocatorIdFromPrevious}>
                          <FontAwesomeIcon icon="sync"/>{' '}
                          <Translate contentKey="irexForsahApp.surveyToDos.editView.btnGetLocatorFromPrevious">Get LocatorId from previous</Translate>
                        </Button>

                      </div>
                    ) : (
                      <div className='row' style={{paddingLeft: 0}}>
                        <Col md="6" style={{paddingLeft: 0}}>
                          <input name="localtorId" id="surveyToDo-localtorId" readOnly
                            data-cy="localtorId" value={locatorId} type="text" 
                            className="is-touched is-valid form-control" aria-invalid="false" />
                        </Col>

                        <Col md="6">
                          <Button className="me-2" color="info" onClick={handleLocatorIdEdition}>
                            <FontAwesomeIcon icon={faEdit}/>{' '}
                            <Translate contentKey="irexForsahApp.surveyToDos.editView.btnEdit">Edit</Translate>
                          </Button>

                        </Col>
                      
                      </div>
                    )
                  }
                </Row>
              </div>

              <Button onClick={handleClose} className="btn btn-secondary me-2" 
                  id="jh-create-entity" data-cy="entityCreateButton">
                <FontAwesomeIcon icon="arrow-left" />{' '}
                <Translate contentKey="irexForsahApp.surveyToDos.buttons.back">Back</Translate>
              </Button>
              &nbsp;

              {
                institutionWithoutSurvey ? (
                  <Alert color="warning" style={{marginTop: 5}}> 
                    <FontAwesomeIcon icon={faWarning} />{' '}
                    <Translate contentKey="irexForsahApp.surveyToDos.editView.noSurveyFoundMessage">No survey available</Translate>
                  </Alert>
                ) : (
                  
                  <Button color="primary" id="save-entity" data-cy="entityCreateSaveButton" type="submit" disabled={updating}>
                    <FontAwesomeIcon icon="save" />
                    &nbsp;
                    <Translate contentKey="entity.action.save">Save</Translate>
                  </Button>
                )
              }

              
              

            </ValidatedForm>
          )}
        </Col>
      </Row>

    </div>
  );
};

export default InstitutionSurveyToDoEdit;
