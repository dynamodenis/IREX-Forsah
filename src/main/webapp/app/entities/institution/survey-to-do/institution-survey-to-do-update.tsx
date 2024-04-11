import React, { useEffect, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, Alert, Card, CardBody, CardHeader, Input } from 'reactstrap';
import { Translate, ValidatedField, ValidatedForm, translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faEdit, faWarning, faCheck, faTimes, faPlusSquare, faHandPointer, faSpinner, faArrowLeftLong } from '@fortawesome/free-solid-svg-icons';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntity as getInstitutionEntity } from '../institution.reducer';
import { updateEntity, createEntity, getEntity, reset, getAllStates, getNewLocatorId, setInstitutionId, getEntitiesByInstitution } from './surveyToDo.reducer';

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
  const [showGetLocatorIdFromPrevious, setShowGetLocatorIdFromPrevious] = useState(false);
  const [previousLocatorIdSelected, setPreviousLocatorIdSelected] = useState(-1);
  const [othersToDosFiltered, setOthersToDosFiltered] = useState([]);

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
  const institutionLoading = useAppSelector(state => state.institution.loading);
  const surveyToDoEntity = useAppSelector(state => state.surveyToDo.entity);
  const loading = useAppSelector(state => state.surveyToDo.loading);
  const updateSuccess = useAppSelector(state => state.surveyToDo.updateSuccess);
  const othersToDos = useAppSelector(state => state.surveyToDo.entities);
  const updating = useAppSelector(state => state.surveyToDo.updating);
  const states = useAppSelector(state => state.surveyToDo.toDoStates);
  const newLocatorIdCreated = useAppSelector(state => state.surveyToDo.newLocatorId);
  const surveys = useAppSelector(state => state.survey.entities);
  const surveysLoading = useAppSelector(state => state.survey.loading);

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

  useEffect(() => {
    let othersAux = othersToDos;
    if (othersToDos && othersToDos.length > 0) {
      if (!isNew) {
        othersAux = othersToDos.filter(todo => todo.id !== surveyToDoEntity.id);
      }
      setPreviousLocatorIdSelected(othersAux[0].locatorId);      
    }
    setOthersToDosFiltered(othersAux);
  }, [othersToDos]);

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

  const defaultValues = () => isNew ? {} : { 
    ...surveyToDoEntity,
    survey: surveyToDoEntity?.survey?.id, 
  };

  const generateNewLocatorId = () => {
    dispatch(getNewLocatorId());
  };

  const getLocatorIdFromPrevious = () => {
    setShowGetLocatorIdFromPrevious(true);
    dispatch(getEntitiesByInstitution({ sort: 'id,desc', institutionId: id }));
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

  const handelChangeOtherLocatorId = event => {
    setPreviousLocatorIdSelected(event.target.value);
  };

  const confirmSelPreviousLocId = () => {
    setLocatorId(previousLocatorIdSelected);
    buildLink(previousLocatorIdSelected);
    setLocatorIdGenerated(true);
    setShowGetLocatorIdFromPrevious(false);
  };

  const cancelSelPreviousLocId = () => {
    setShowGetLocatorIdFromPrevious(false);
    if (locatorId) {
      setLocatorIdGenerated(true);
    }
  };
  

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
        {(loading || institutionLoading || surveysLoading) ? (
            <p>Loading... <FontAwesomeIcon icon={faSpinner} spin={true}/></p>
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


              {
                institutionEntity && institutionEntity.name && (
                <div className='mb-3'>
                  <label className='form-label'>
                    <Translate contentKey="irexForsahApp.surveyToDos.editView.institution">Institution</Translate>
                  </label>
                  <input type='text' name="institution" value={institutionEntity.name}
                  readOnly id="survey-to-do-institution" className='form-control' />
                  </div>
                ) 
              }

              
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

              <div className="mb-3">
                <label htmlFor="surveyToDo-locatorId" id="locatorIdLabel" className="form-label">
                <Translate contentKey="irexForsahApp.surveyToDos.editView.locatorId">Locator ID</Translate>
                </label>
                
                <Row>
                  {
                    locatorIdGenerated == false ? (
                      <div style={{paddingLeft: 0}}>

                      {
                        showGetLocatorIdFromPrevious ? (
                          <div style={{paddingLeft: 0}}>
                            <Card>
                              <CardHeader>
                                <h4>
                                  <Translate contentKey="irexForsahApp.surveyToDos.editView.selectPreviousLocatorIdTile">Previous Survey To Do</Translate>
                                </h4>
                              </CardHeader>
                              <CardBody>
                                <Row>
                                  {
                                    othersToDosFiltered.length == 0 ? (                                     

                                        <Alert color="warning">
                                          <Row>
                                            <Col md="10">
                                              <FontAwesomeIcon icon={faWarning} />{' '}
                                              <Translate contentKey="irexForsahApp.surveyToDos.editView.noPreviousSurveyToDoFound">No previous Survey To Do found</Translate>
                                            </Col>
                                            <Col md="2" className='justify-content-end'>
                                              <Button color="secondary" className='justify-content-end' onClick={cancelSelPreviousLocId}>
                                                <FontAwesomeIcon icon={faArrowLeftLong}/>
                                              </Button>
                                            </Col>
                                          </Row>
                                        </Alert>
                                    ) : (
                                      <Row> 
                                        <Col md="10">
                                          <Input id="selectOtherLocatorId" name="select" type="select"
                                            onChange={handelChangeOtherLocatorId} >
                                            {
                                              othersToDosFiltered.map(todo => (                                          
                                                  <option key={todo.locatorId} value={todo.locatorId}>
                                                    [{todo.status}] | Locator: {todo.locatorId} | Survey: {todo.survey.name}
                                                    {
                                                      todo.comment && (' | ' + todo.comment)
                                                    }
                                                  </option>                                          
                                              ))
                                            }
                                            </Input>
                                          </Col>

                                          <Col md="2" className='justify-content-end'>
                                            <Button color="primary" className='pad-buttons me-2' onClick={confirmSelPreviousLocId}>
                                              <FontAwesomeIcon icon={faCheck}/>
                                            </Button>

                                            <Button color="secondary" onClick={cancelSelPreviousLocId}>
                                              <FontAwesomeIcon icon={faTimes}/>
                                            </Button>
                                          </Col>
                                      </Row>
                                    )
                                  }


                                  
                                </Row>
                              </CardBody>
                            </Card>

                          </div>
                        ) : (
                          <div style={{paddingLeft: 0}}>
                            <Button className="me-2" color="info" onClick={generateNewLocatorId}>
                              <FontAwesomeIcon icon={faPlusSquare} />{' '}
                              <Translate contentKey="irexForsahApp.surveyToDos.editView.bntNewLocatorId">Generate LocatorId</Translate>
                            </Button>

                            <Button className="me-2" color="info" onClick={getLocatorIdFromPrevious}>
                              <FontAwesomeIcon icon={faHandPointer}/>{' '}
                              <Translate contentKey="irexForsahApp.surveyToDos.editView.btnGetLocatorFromPrevious">Get LocatorId from previous</Translate>
                            </Button>
                        </div>
                        )
                      }

                      </div>
                    ) : (
                      <div className='row' style={{paddingLeft: 0}}>
                        <Col md="6" style={{paddingLeft: 0}}>
                          <input name="locatorId" id="surveyToDo-locatorId" readOnly
                            data-cy="locatorId" value={locatorId} type="text" 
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

              <ValidatedField label={translate('irexForsahApp.surveyToDos.editView.link')}
                id="surveyToDo-link" name="link" data-cy="link" type="text" readOnly value={link} />


                {
                institutionWithoutSurvey ? (
                  <Alert color="warning" style={{marginTop: 5}}> 
                    <FontAwesomeIcon icon={faWarning} />{' '}
                    <Translate contentKey="irexForsahApp.surveyToDos.editView.noSurveyFoundMessage">No survey available</Translate>
                  </Alert>
                ) : (
                  
                  <Button color="primary" className='pad-buttons' id="save-entity" data-cy="entityCreateSaveButton" type="submit" disabled={updating}>
                    <FontAwesomeIcon icon="save" />
                    &nbsp;
                    <Translate contentKey="entity.action.save">Save</Translate>
                  </Button>
                )
              }
              &nbsp;

              <Button onClick={handleClose} className="btn btn-secondary me-2" 
                  id="jh-create-entity" data-cy="entityCreateButton">
                <FontAwesomeIcon icon="arrow-left" />{' '}
                <Translate contentKey="irexForsahApp.surveyToDos.buttons.back">Back</Translate>
              </Button>
              
            </ValidatedForm>
          )}
        </Col>
      </Row>

    </div>
  );
};

export default InstitutionSurveyToDoEdit;
