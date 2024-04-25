import React, { useState, useEffect } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, FormText } from 'reactstrap';
import { Translate, translate, ValidatedField, ValidatedForm } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { mapIdList } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getUsers } from 'app/modules/administration/user-management/user-management.reducer';
import { getEntity, updateEntity, createEntity, reset } from './institution.reducer';
import { getEntities as getRegions } from 'app/entities/other-reducers/region-reducer';
import { getEntities as getGovernorates } from 'app/entities/other-reducers/governorate-reducer';
import { getEntities as getAvailableFacilities } from 'app/entities/other-reducers/availableFacilities-reducer';
import { getEntities as getAccreditationBodies} from 'app/entities/other-reducers/accreditationBodies-reducer';
import { getEntities as getProgramLevels } from 'app/entities/other-reducers/programsLevel-reducer';
import { getEntities as getTrainingPrograms } from 'app/entities/other-reducers/trainingProgram-reducer';

import {validateField, ValidationConfig} from 'app/shared/util/field-validator';
import { toast } from 'react-toastify';

export const InstitutionUpdate = ({ isIrexAdmin = false }) => {
  const dispatch = useAppDispatch();
  const navigate = useNavigate();

  const [address, setAddress] = useState('');
  const [otherLocations, setOtherLocations] = useState('');
  const [focalPointName, setFocalPointName] = useState('');
  const [email, setEmail] = useState('');
  const [mobilePhone, setMobilePhone] = useState('');
  const [telephone, setTelephone] = useState('');
  const [entityUsers, setEntityUsers] = useState([]);

  const [selectedRegionOption, setSelectedRegionOption] = useState(1);
  const [selectedGovernorateOption, setSelectedGovernorateOption] = useState(1);
  const [selectedAvailableFacilitiesOptions, setSelectedAvailableFacilitiesOptions] = useState([]);
  const [selectedAccreditationBodyOption, setSelectedAccreditationBodyOption] = useState(1);
  const [selectedProgramLevelOption, setSelectedProgramLevelOption] = useState(1);
  const [selectedTrainingProgramOptions, setSelectedTrainingProgramOptions] = useState([]);
  const [selectedAgeGroupOptions, setSelectedAgeGroupOptions] = useState([]);
  const [selectedAgeGroupOptionsTxt, setSelectedAgeGroupOptionsTxt] = useState("");

  const [regionChanged, setRegionChanged] = useState(false);
  const [haveValidationErrors, setHaveValidationErrors] = useState(false);


  const { id } = useParams<'id'>();
  const isNew = id === undefined;

  const users = useAppSelector(state => state.userManagement.users);
  const institutionEntity = useAppSelector(state => state.institution.entity);
  const loading = useAppSelector(state => state.institution.loading);
  const updating = useAppSelector(state => state.institution.updating);
  const updateSuccess = useAppSelector(state => state.institution.updateSuccess);
  const regions = useAppSelector(state => state.region.entities);
  const governorates = useAppSelector(state => state.governorate.entities);
  const availableFacilities = useAppSelector(state => state.availableFacilities.entities);
  const accreditationBodies = useAppSelector(state => state.accreditationBody.entities);
  const programLevels = useAppSelector(state => state.programLevel.entities);
  const trainingPrograms = useAppSelector(state => state.trainingProgram.entities);
  const ageGroups = ['10-19', '20-29', '30-39', '40-49', '50-59', '60+'];

  const handleClose = () => {
    navigate('/institution');
  };

  useEffect(() => {
    if (isNew) {
      dispatch(reset());
    } else {
      dispatch(getEntity(id));
    }

    if (isIrexAdmin) { dispatch(getUsers({})); }
    dispatch(getRegions({}));
    dispatch(getAvailableFacilities({}));
    dispatch(getAccreditationBodies({}));
    dispatch(getProgramLevels({}));
    dispatch(getTrainingPrograms({}));
  }, []);

  useEffect(() => {
    if (institutionEntity && loading === false) {
      setAddress(institutionEntity.address);
      setOtherLocations(institutionEntity.otherLocations);
      setFocalPointName(institutionEntity.focalPointName);
      setEmail(institutionEntity.email);
      setMobilePhone(institutionEntity.mobilePhone);
      setTelephone(institutionEntity.telephone);

      setSelectedRegionOption(institutionEntity.region?.id);
      if (institutionEntity.governorate) {
        setSelectedGovernorateOption(institutionEntity.governorate.id);
      }
      if(institutionEntity.availableFacilities) {
        setSelectedAvailableFacilitiesOptions(institutionEntity.availableFacilities.map(f => f.id));
      }
      setSelectedAccreditationBodyOption(institutionEntity.accreditationBody?.id);
      setSelectedProgramLevelOption(institutionEntity.programLevel?.id);
      if (institutionEntity.trainingProgramEconomicSectors) {
        setSelectedTrainingProgramOptions(institutionEntity.trainingProgramEconomicSectors.map(p => p.id));
      }
      setSelectedAgeGroupOptions(ungroupAgeGroups(institutionEntity.ageGroups));
      setSelectedAgeGroupOptionsTxt(institutionEntity.ageGroups);

      if (isIrexAdmin) {
        setEntityUsers(institutionEntity.users);
      }
    }
  }, [institutionEntity]);

  useEffect(() => {
    if (updateSuccess) {
      handleClose();
    }
  }, [updateSuccess]);

  useEffect(() => {
    if (isNew) {
      const firstRegion = regions[0];
      if (firstRegion) {
        setSelectedRegionOption(firstRegion.id);
      }
    }
  }, [regions]);

  useEffect(() => {
    if (governorates.length > 0) {
      if (isNew || (!isNew && regionChanged)) {
        const firstGovernorate = governorates[0];
        setSelectedGovernorateOption(firstGovernorate.id);
      }
    } else {
      setSelectedGovernorateOption(null);
    }
  }, [governorates]);

  useEffect(() => {
    if (isNew) {
      const firstAccBody = accreditationBodies[0];
      if (firstAccBody) {
        setSelectedAccreditationBodyOption(firstAccBody.id);
      }
    }
  }, [accreditationBodies]);

  useEffect(() => {
    if (isNew) {
      const firstProgramLevel = programLevels[0];
      if (firstProgramLevel) {
        setSelectedProgramLevelOption(firstProgramLevel.id);
      }
    }
  }, [programLevels]);

  useEffect(() => {
    if (selectedRegionOption) {
      dispatch(getGovernorates(selectedRegionOption));
    }
  }, [selectedRegionOption]);

  // eslint-disable-next-line complexity
  const saveEntity = values => {
    if (haveValidationErrors) {
      toast.error(translate('irexForsahApp.institution.validations.haveErrors'));
      return;
    }

    if (values.id !== undefined && typeof values.id !== 'number') {
      values.id = Number(values.id);
    }
    const users = isIrexAdmin ? mapIdList(values.users) : mapIdList(entityUsers);

    const entity = {
      ...institutionEntity,
      ...values,
      address,
      otherLocations,
      focalPointName,
      email,
      mobilePhone,
      telephone,
      users: mapIdList(values.users),
      region: {id: selectedRegionOption},
      governorate: {id: selectedGovernorateOption},
      availableFacilities: mapIdFromList(selectedAvailableFacilitiesOptions),
      accreditationBody: {id: selectedAccreditationBodyOption},
      programLevel: {id: selectedProgramLevelOption},
      trainingProgramEconomicSectors: mapIdFromList(selectedTrainingProgramOptions),
      ageGroups: selectedAgeGroupOptionsTxt
    };

    if (isNew) {
      dispatch(createEntity(entity));
    } else {
      dispatch(updateEntity(entity));
    }
  };

  const mapIdFromList = (values) => {
    let result = [];
    if (values) {
      result = values.map((id: any) => ({ id }));
    }
    return result;
  }

  const ungroupAgeGroups = (ageGroups) => {
    if(!ageGroups || ageGroups == "") return "";
    return ageGroups.split(';');
  }

  const defaultValues = () =>
    isNew ? {} : {
          ...institutionEntity,
          users: institutionEntity?.users?.map(e => e.id.toString())
        };

        

  const handleRegionChange = (e) => {
    setSelectedRegionOption(parseInt(e.target.value));
    setRegionChanged(true);
  };

  const handleGovernorateChange = (e) => {
    setSelectedGovernorateOption(parseInt(e.target.value));
  }

  const handleAvailableFacilitiesChange = (e) => {
    const value = parseInt(e.target.value);
    if (selectedAvailableFacilitiesOptions.includes(value)) {
      setSelectedAvailableFacilitiesOptions(selectedAvailableFacilitiesOptions.filter(i => i !== value));
    } else {
      setSelectedAvailableFacilitiesOptions([...selectedAvailableFacilitiesOptions, value]);
    }
  }

  const handleAccreditationBodyChange = (e) => {
    setSelectedAccreditationBodyOption(parseInt(e.target.value));
  }

  const handleProgramLevelChange = (e) => {
    setSelectedProgramLevelOption(parseInt(e.target.value));
  }

  const handleTrainingProgramChange = (e) => {
    const value = parseInt(e.target.value);
    if (selectedTrainingProgramOptions.includes(value)) {
      setSelectedTrainingProgramOptions(selectedTrainingProgramOptions.filter(i => i !== value));
    } else {
      setSelectedTrainingProgramOptions([...selectedTrainingProgramOptions, value]);
    }
  }

  const handleAgeGroupChange = (e) => {
    const value = e.target.value;
    let currentAgeGroupOptions = selectedAgeGroupOptions;
    if (selectedAgeGroupOptions.includes(value)) {
      currentAgeGroupOptions = selectedAgeGroupOptions.filter(i => i !== value);
    } else {
      currentAgeGroupOptions = [...selectedAgeGroupOptions, value];
    }
    setSelectedAgeGroupOptions(currentAgeGroupOptions);
    setSelectedAgeGroupOptionsTxt(currentAgeGroupOptions.join(';'));
  }


  // VALIDATION SECTION
  const emailValidationConfig: ValidationConfig = {
    emailPattern: { message: translate('irexForsahApp.institution.validations.email') }
  };
  const handleEmailChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { value } = e.target;
    setEmail(value);
    const isValid = validateField('institution-email', value, emailValidationConfig);
    setHaveValidationErrors(!isValid);
  };

  const mobilephoneValidationConfig: ValidationConfig = {
    pattern: { value: new RegExp('^05[0-9]{8}$'), message: translate('irexForsahApp.institution.validations.mobilephone') }
  };
  const handleMobilephoneChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { value } = e.target;
    setMobilePhone(value);
    const isValid = validateField('institution-mobilePhone', value, mobilephoneValidationConfig);
    setHaveValidationErrors(!isValid);
  };

  const telephoneValidationConfig: ValidationConfig = {
    pattern: { value: new RegExp('^0[0-9]{8}$'), message: translate('irexForsahApp.institution.validations.telephone') }
  };
  const handleTelephoneChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { value } = e.target;
    setTelephone(value);
    const isValid = validateField('institution-telephone', value, telephoneValidationConfig);
    setHaveValidationErrors(!isValid);
  };


  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h2 id="irexForsahApp.institution.home.createOrEditLabel" data-cy="InstitutionCreateUpdateHeading">
            <Translate contentKey="irexForsahApp.institution.home.createOrEditLabel">Create or edit a Institution</Translate>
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
                  id="institution-id"
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}
              <ValidatedField
                label={translate('irexForsahApp.institution.name')}
                id="institution-name"
                name="name"
                data-cy="name"
                type="text"
                validate={{
                  required: { value: true, message: translate('entity.validation.required') },
                }}
              />

              <ValidatedField
                label={translate('irexForsahApp.institution.logo')}
                id="institution-logo"
                name="logo"
                data-cy="logo"
                type="text"
              />


              <div className="card survey-card my-3 mb-5">
                <div className="card-header">
                  <h3 className="pt-2">
                    <Translate contentKey="irexForsahApp.institution.locationTitle">Locations</Translate>
                  </h3>
                </div>
                <div className="card-body pb-1 pt-4 border-0">

                    <ValidatedField
                      label={translate('irexForsahApp.institution.address')}
                      id="institution-address"
                      name="address"
                      data-cy="address"
                      type="text"
                      value={address}
                      onChange={(e) => setAddress(e.target.value)}
                    />

                    <div className="row mb-3 mt-5">
                      <p>
                        <label className="col-3 col-form-label" htmlFor="region">
                          <Translate contentKey="irexForsahApp.institution.region">Region</Translate>
                        </label>
                      </p>

                      {regions
                        ? regions.map(otherEntity => (
                            <div className="col" key={otherEntity.id}>
                              <label>
                                <input
                                  type="radio"
                                  value={otherEntity.id}
                                  checked={selectedRegionOption === otherEntity.id}
                                  onChange={handleRegionChange}
                                />
                                {' '}{otherEntity.name}
                              </label>
                            </div>
                          ))
                        : null}
                      
                    </div>

                    { governorates && governorates.length > 0 &&
                      <div className="row mb-3 mt-5">
                        <label className="col-3 col-form-label" htmlFor="governorate">
                          <Translate contentKey="irexForsahApp.institution.governorate">Governorate</Translate>
                        </label>

                        {governorates.map(otherEntity => (
                              <label key={otherEntity.id}>
                                <input
                                  type="radio"
                                  value={otherEntity.id}
                                  checked={selectedGovernorateOption === otherEntity.id}
                                  onChange={handleGovernorateChange}
                                />
                                {' '}{otherEntity.name}
                              </label>
                          ))}

                      </div>
                    }

                    <ValidatedField
                      label={translate('irexForsahApp.institution.otherLocations')}
                      id="institution-otherLocations"
                      name="otherLocations"
                      data-cy="otherLocations"
                      type="text"
                      value={otherLocations}
                      onChange={(e) => setOtherLocations(e.target.value)}
                    />
                    
                </div>
              </div>

              <div className="card survey-card my-3 mb-5">
                <div className="card-header">
                  <h3 className="pt-2">
                  <Translate contentKey="irexForsahApp.institution.contactInfoTitle">Contact Information</Translate>
                  </h3>
                </div>

                <div className="card-body pb-1 pt-4 border-0">

                  <ValidatedField
                      label={translate('irexForsahApp.institution.focalPointName')}
                      id="institution-focalPointName"
                      name="focalPointName"
                      data-cy="focalPointName"
                      type="text"
                      value={focalPointName}
                      onChange={(e) => setFocalPointName(e.target.value)}
                    />

                  <ValidatedField
                      label={translate('irexForsahApp.institution.email')}
                      id="institution-email"
                      name="email"
                      data-cy="email"
                      type="email"
                      value={email}
                      onChange={handleEmailChange}
                    />

                  <ValidatedField
                    label={translate('irexForsahApp.institution.mobilePhone')}
                    id="institution-mobilePhone"
                    name="mobilePhone"
                    data-cy="mobilePhone"
                    type="text"
                    value={mobilePhone}
                    onChange={handleMobilephoneChange}
                  />

                  <ValidatedField
                    label={translate('irexForsahApp.institution.telephone')}
                    id="institution-telephone"
                    name="telephone"
                    data-cy="telephone"
                    type="text"
                    value={telephone}
                    onChange={handleTelephoneChange}
                  />
                  

                </div>

              </div>

              
              <ValidatedField
                label={translate('irexForsahApp.institution.yearOfEstablishment')}
                id="institution-yearEstablishment"
                name="yearEstablishment"
                data-cy="yearEstablishment"
                type="text"                
                validate={{
                  min: { value: 1900, message: translate('irexForsahApp.institution.validations.year') },
                  max: { value: new Date().getFullYear(), message: translate('irexForsahApp.institution.validations.year') },
                  pattern: { value: new RegExp('^[0-9]{4}$'), message: translate('irexForsahApp.institution.validations.year') }
                }}
              />

              <ValidatedField
                label={translate('irexForsahApp.institution.totalSurfaceArea')}
                id="institution-totalSurfaceArea"
                name="totalSurfaceArea"
                data-cy="totalSurfaceArea"
                type="text"                
                validate={{
                  pattern: { value: new RegExp('^[0-9]+(\.[0-9]{1})?$'), message: translate('irexForsahApp.institution.validations.totalSurfaceArea') }
                }}
              />


              <div className="row mb-3 mt-5">
                <p>
                  <label className="col-3 col-form-label" htmlFor="availableFacilities">
                    <Translate contentKey="irexForsahApp.institution.availableFacilities">Available Facilities</Translate>
                  </label> 
                </p>                

                {availableFacilities
                  ? availableFacilities.map(otherEntity => (
                      <div className="col" key={otherEntity.id}>
                        <label>
                          <input
                            type="checkbox"
                            value={otherEntity.id}
                            checked={selectedAvailableFacilitiesOptions.includes(otherEntity.id)}
                            onChange={handleAvailableFacilitiesChange}
                          />
                          {' '}{otherEntity.name}
                        </label>
                      </div>
                    ))
                  : null}
                
              </div>

              <div className="row mb-3 mt-5">
                <p>
                  <label className="col-3 col-form-label" htmlFor="accreditationBody">
                    <Translate contentKey="irexForsahApp.institution.accreditationBody">Accreditation Body</Translate>
                  </label>
                </p>

                {accreditationBodies
                  ? accreditationBodies.map(otherEntity => (
                      <div className="col" key={otherEntity.id}>
                        <label>
                          <input
                            type="radio"
                            value={otherEntity.id}
                            checked={selectedAccreditationBodyOption === otherEntity.id}
                            onChange={handleAccreditationBodyChange}
                          />
                          {' '}{otherEntity.name}
                        </label>
                      </div>
                    ))
                  : null}
              </div>

              <div className="row my-3 mb-5">
                <p>
                  <label className="col-3 col-form-label" htmlFor="programLevel">
                    <Translate contentKey="irexForsahApp.institution.programLevel">Program Level</Translate>
                  </label>
                </p>

                {programLevels
                  ? programLevels.map(otherEntity => (
                        <label key={otherEntity.id}>
                          <input
                            type="radio"
                            value={otherEntity.id}
                            checked={selectedProgramLevelOption === otherEntity.id}
                            onChange={handleProgramLevelChange}
                          />
                          {' '}{otherEntity.name}
                        </label>
                    ))
                  : null}
              </div>
                

              <ValidatedField
                label={translate('irexForsahApp.institution.numberPrograms')}
                id="institution-numberPrograms"
                name="numberPrograms"
                data-cy="numberPrograms"
                type="number"
                validate={{
                  min: { value: 0, message: translate('irexForsahApp.institution.validations.min-0') }
                }}
              />


              <div className="row mb-3 mt-5">
                <p>
                  <label className="col-3 col-form-label" htmlFor="trainingPrograms">
                    <Translate contentKey="irexForsahApp.institution.trainingPrograms">Training Programs</Translate>
                  </label>
                </p>

                {trainingPrograms
                  ? trainingPrograms.map(otherEntity => (
                      <div className="col" key={otherEntity.id}>
                        <label>
                          <input
                            type="checkbox"
                            value={otherEntity.id}
                            checked={selectedTrainingProgramOptions.includes(otherEntity.id)}
                            onChange={handleTrainingProgramChange}
                          />
                          {' '}{otherEntity.name}
                        </label>
                      </div>
                    ))
                  : null}
              </div>


              <ValidatedField
                label={translate('irexForsahApp.institution.numberFullTimeStudents')}
                id="institution-numberFullTimeStudents"
                name="numberFullTimeStudents"
                data-cy="numberFullTimeStudents"
                type="number"
                validate={{
                  min: { value: 0, message: translate('irexForsahApp.institution.validations.min-0') }
                }}
              />

              <ValidatedField
                label={translate('irexForsahApp.institution.numberPartTimeStudents')}
                id="institution-numberPartTimeStudents"
                name="numberPartTimeStudents"
                data-cy="numberPartTimeStudents"
                type="number"
                validate={{
                  min: { value: 0, message: translate('irexForsahApp.institution.validations.min-0') }
                }}
              />

              <div className="row mb-3 mt-5">
                <p>
                  <label className="col-3 col-form-label" htmlFor="ageGroupOfStudents">
                    <Translate contentKey="irexForsahApp.institution.ageGroupOfStudents">Age group of students trained</Translate>
                  </label> 
                </p>

                {ageGroups.map(ageGroup => (
                  <div className="col" key={ageGroup}>
                    <label>
                      <input
                        type="checkbox"
                        value={ageGroup}
                        checked={selectedAgeGroupOptions.includes(ageGroup)}
                        onChange={handleAgeGroupChange}
                      />
                      {' '}{ageGroup}
                    </label>
                  </div>
                ))}
              </div>


              <ValidatedField
                label={translate('irexForsahApp.institution.comment')}
                id="institution-comment"
                name="comment"
                data-cy="comment"
                type="textarea"
              />

              {
                isIrexAdmin &&
                <ValidatedField
                  label={translate('irexForsahApp.institution.user')}
                  id="institution-user"
                  data-cy="user"
                  type="select"
                  multiple
                  name="users">
                  {users
                    ? users.map(otherEntity => (
                        <option value={otherEntity.id} key={otherEntity.id}>
                          {otherEntity.firstName} {otherEntity.lastName}
                        </option>
                      ))
                    : null}
                </ValidatedField>
              }

              <Button tag={Link} id="cancel-save" data-cy="entityCreateCancelButton" to="/institution" replace color="info">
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

export default InstitutionUpdate;
