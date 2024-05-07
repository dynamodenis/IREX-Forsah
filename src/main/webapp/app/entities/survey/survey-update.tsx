import React, { useEffect } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, UncontrolledTooltip } from 'reactstrap';
import { Translate, translate, ValidatedField, ValidatedForm } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { mapIdList } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntities as getInstitutions } from 'app/entities/institution/institution.reducer';
import { getEntity, updateEntity } from './survey.reducer';

export const SurveyUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const { id } = useParams<'id'>();

  const institutions = useAppSelector(state => state.institution.entities);
  const surveyEntity = useAppSelector(state => state.survey.entity);
  const loading = useAppSelector(state => state.survey.loading);
  const updating = useAppSelector(state => state.survey.updating);
  const updateSuccess = useAppSelector(state => state.survey.updateSuccess);
  const account = useAppSelector(state => state.authentication.account);

  const handleClose = () => {
    navigate('/usersHome/survey');
  };

  useEffect(() => {
    dispatch(getEntity(id));
    dispatch(getInstitutions(account.login));
  }, []);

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
      ...surveyEntity,
      ...values,
      institutions: mapIdList(values.institutions),
    };

    dispatch(updateEntity(entity));
  };

  const defaultValues = () => ({
      ...surveyEntity,
      institutions: surveyEntity?.institutions?.map(e => e.id.toString()),
  });


  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 id="irexForsahApp.survey.home.createOrEditLabel" data-cy="SurveyCreateUpdateHeading">
            <Translate contentKey="irexForsahApp.survey.home.createOrEditLabel">Create or edit a Survey</Translate>
          </h2>
        </Col>
      </Row>
      <Row className="justify-content-center">
        <Col md="8">
          {loading ? (
            <p>Loading...</p>
          ) : (
            <ValidatedForm defaultValues={defaultValues()} onSubmit={saveEntity}>
              <ValidatedField
                label={translate('irexForsahApp.survey.idCode')}
                id="survey-idCode"
                name="idCode"
                readOnly
                data-cy="idCode"
                type="text"
                validate={{
                  required: { value: true, message: translate('entity.validation.required') },
                }}
              />
              <UncontrolledTooltip target="idCodeLabel">
                <Translate contentKey="irexForsahApp.survey.help.idCode" />
              </UncontrolledTooltip>
              <ValidatedField
                label={translate('irexForsahApp.survey.publicLink')}
                id="survey-publicLink"
                name="publicLink"
                readOnly
                data-cy="publicLink"
                type="text"
              />
              <ValidatedField label={translate('irexForsahApp.survey.name')} id="survey-name" readOnly name="name" data-cy="name" type="text" />
              <ValidatedField
                label={translate('irexForsahApp.survey.institution')}
                id="survey-institution"
                data-cy="institution"
                type="select"
                multiple
                name="institutions"
              >
                {institutions
                  ? institutions.map(otherEntity => (
                      <option value={otherEntity.id} key={otherEntity.id}>
                        {otherEntity.name}
                      </option>
                    ))
                  : null}
              </ValidatedField>
              <Button tag={Link} id="cancel-save" data-cy="entityCreateCancelButton" to="/usersHome/survey" replace color="info">
                <FontAwesomeIcon icon="arrow-left" />
                &nbsp;
                <span className="d-none d-md-inline">
                  <Translate contentKey="entity.action.back">Back</Translate>
                </span>
              </Button>
              &nbsp;
              <Button color="primary" id="save-entity" data-cy="entityCreateSaveButton" type="submit" disabled={updating}>
                <FontAwesomeIcon icon="save" />
                &nbsp;
                <Translate contentKey="entity.action.save">Save</Translate>
              </Button>
            </ValidatedForm>
          )}
        </Col>
      </Row>
    </div>
  );
};

export default SurveyUpdate;
