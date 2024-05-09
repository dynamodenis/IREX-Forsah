import React, { useState, useEffect } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Button, Row, Col, FormText } from 'reactstrap';
import { Translate, translate, ValidatedField, ValidatedForm, isEmail } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';

import { locales, languages } from 'app/config/translation';
import { getUser, getRoles, updateUser, createUser, reset, resetPassword } from './user-management.reducer';
import { getEntities as getInstitutions, getEntitiesByUser as getInstitutionsByUser} from 'app/entities/institution/institution.reducer';
import { useAppDispatch, useAppSelector } from 'app/config/store';
import { AUTHORITIES } from 'app/config/constants';
import DualListbox from 'app/shared/components/DualListbox';
import { ListboxItem, transformAuthoritiesListToListboxItems, transformToListboxItems } from 'app/shared/util/ListboxItem';
import { extractIds } from 'app/shared/util/entity-utils';

export const UserManagementUpdate = () => {
  const dispatch = useAppDispatch();

  const navigate = useNavigate();

  const [isTvetAdmin, setIsTvetAdmin] = useState(false);
  const [institutionsSelected, setInstitutionsSelected] = useState([])
  const [institutionsCompleted, setInstitutionsCompleted] = useState(false);
  const [rolesSelected, setRolesSelected] = useState([])


  const { login } = useParams<'login'>();
  const isNew = login === undefined;

  const account = useAppSelector(state => state.authentication.account);
  const institutions = useAppSelector(state => state.institution.entities);
  const institutionsByUser = useAppSelector(state => state.institution.institutionsByUser);
  const institutionsByUserLoading = useAppSelector(state => state.institution.institutionsByUserLoading);

  const isInvalid = false;
  const user = useAppSelector(state => state.userManagement.user);
  const loading = useAppSelector(state => state.userManagement.loading);
  const updating = useAppSelector(state => state.userManagement.updating);
  const authorities = useAppSelector(state => state.userManagement.authorities);


  useEffect(() => {
    if (isNew) {
      dispatch(reset());
      setInstitutionsSelected([]);
      setRolesSelected([]);
    } else {
      dispatch(getUser(login));
      dispatch(getInstitutionsByUser(login));
    }
    dispatch(getRoles());
    
    return () => {
      dispatch(reset());
    };
  }, [login]);

  useEffect(() => {
    if (user && user.authorities) {
      setRolesSelected(transformAuthoritiesListToListboxItems(user.authorities));
    }
  }, [user]);


  useEffect(() => {
    if (account && account.login) {
      account.authorities.forEach(authority => {
        if (authority === AUTHORITIES.TVET_ADMIN) {
          setIsTvetAdmin(true);
        }
      });
      dispatch(getInstitutions(account.login));
    }
  }, [account]);

  useEffect(() => {
    setInstitutionsCompleted(false);
    if (isNew) {
      setInstitutionsSelected([]);
      setInstitutionsCompleted(institutions.length > 0);
    } else {
      setInstitutionsSelected([]);
      if (institutions.length > 0 && institutionsByUserLoading == false) {
        setInstitutionsSelected(transformToListboxItems(institutionsByUser));
        setInstitutionsCompleted(true);
      } else setInstitutionsCompleted(false);
    }

  }, [institutions, institutionsByUser]);

  const handleClose = () => {
    navigate('/usersHome/user-management');
  };

  const saveUser = values => {
    if (isTvetAdmin) {
      values.authorities = [AUTHORITIES.TVET_USER];
    } else {
      values.authorities = extractIds(rolesSelected);
      values.linkedInstitutions = extractIds(institutionsSelected);
    }

    if (isNew) {
      dispatch(createUser(values));
    } else {
      dispatch(updateUser(values));
    }
    handleClose();
  };
 
  const resetUserPassword = (pEmail: string) => {
    if (isNew == false) {
      dispatch(resetPassword(pEmail));
      handleClose();
    }
  }
  const handleInstitutionSelectionChange = (newSelectedItems: ListboxItem[]) => {
    setInstitutionsSelected(newSelectedItems);
  };

  const handleRolSelectionChange = (newSelectedItems: ListboxItem[]) => {
    setRolesSelected(newSelectedItems);
  };
  
  return (
    <div>
      <Row className="justify-content-center">
        <Col md="8">
          <h1>
            <Translate contentKey="userManagement.home.createOrEditLabel">Create or edit a User</Translate>
          </h1>
        </Col>
      </Row>
      <Row className="justify-content-center">
        <Col md="8">
          {loading ? (
            <p>Loading...</p>
          ) : (
            <ValidatedForm onSubmit={saveUser} defaultValues={user}>
              {user.id ? (
                <ValidatedField
                  type="text"
                  name="id"
                  required
                  readOnly
                  label={translate('global.field.id')}
                  validate={{ required: true }}
                />
              ) : null}
              <ValidatedField
                type="text"
                name="login"
                label={translate('userManagement.login')}
                validate={{
                  required: {
                    value: true,
                    message: translate('register.messages.validate.login.required'),
                  },
                  pattern: {
                    value: /^[a-zA-Z0-9!$&*+=?^_`{|}~.-]+@[a-zA-Z0-9-]+(?:\\.[a-zA-Z0-9-]+)*$|^[_.@A-Za-z0-9-]+$/,
                    message: translate('register.messages.validate.login.pattern'),
                  },
                  minLength: {
                    value: 1,
                    message: translate('register.messages.validate.login.minlength'),
                  },
                  maxLength: {
                    value: 50,
                    message: translate('register.messages.validate.login.maxlength'),
                  },
                }}
              />

              {
                isTvetAdmin == false && authorities && authorities.length > 0 &&
                <DualListbox
                  items={transformAuthoritiesListToListboxItems(authorities)}
                  selectedItems={rolesSelected}
                  label={translate('userManagement.profiles')}
                  id="user-authorities"
                  name="authorities"
                  onSelectionChange={handleRolSelectionChange}
                />
              }
              
              <ValidatedField
                type="text"
                name="firstName"
                label={translate('userManagement.firstName')}
                validate={{
                  required: {
                    value: true,
                    message: translate('register.messages.validate.firstName.required'),
                  },
                  maxLength: {
                    value: 50,
                    message: translate('entity.validation.maxlength', { max: 50 }),
                  },
                }}
              />
              <ValidatedField
                type="text"
                name="lastName"
                label={translate('userManagement.lastName')}
                validate={{
                  required: {
                    value: true,
                    message: translate('register.messages.validate.lastName.required'),
                  },
                  maxLength: {
                    value: 50,
                    message: translate('entity.validation.maxlength', { max: 50 }),
                  },
                }}
              />
              <FormText>This field cannot be longer than 50 characters.</FormText>
              <ValidatedField
                name="email"
                label={translate('global.form.email.label')}
                placeholder={translate('global.form.email.placeholder')}
                type="email"
                validate={{
                  required: {
                    value: true,
                    message: translate('global.messages.validate.email.required'),
                  },
                  minLength: {
                    value: 5,
                    message: translate('global.messages.validate.email.minlength'),
                  },
                  maxLength: {
                    value: 254,
                    message: translate('global.messages.validate.email.maxlength'),
                  },
                  validate: v => isEmail(v) || translate('global.messages.validate.email.invalid'),
                }}
              />
              <ValidatedField
                type="checkbox"
                name="activated"
                check
                value={true}
                disabled={!user.id}
                label={translate('userManagement.activated')}
              />
              <ValidatedField type="select" name="langKey" label={translate('userManagement.langKey')}>
                {locales.map(locale => (
                  <option value={locale} key={locale}>
                    {languages[locale].name}
                  </option>
                ))}
              </ValidatedField>

              {
                isTvetAdmin == false && institutionsCompleted &&
                <DualListbox
                  items={transformToListboxItems(institutions)}
                  selectedItems={institutionsSelected}
                  label={translate('userManagement.institutions')}
                  id="user-institution"
                  name="institution"
                  onSelectionChange={handleInstitutionSelectionChange}
                />
              }
              
              <Row>
                <Col>
                  <Button tag={Link} to="/usersHome/user-management" replace color="info">
                    <FontAwesomeIcon icon="arrow-left" />
                    &nbsp;
                    <span className="d-none d-md-inline">
                      <Translate contentKey="entity.action.back">Back</Translate>
                    </span>
                  </Button>
                  &nbsp;

                  <Button color="primary" type="submit" disabled={isInvalid || updating}>
                    <FontAwesomeIcon icon="save" />
                    &nbsp;
                    <Translate contentKey="entity.action.save">Save</Translate>
                  </Button>
                </Col>
                {
                  isNew == false &&
                  <Col className="d-flex justify-content-end">                  
                    <Button onClick={() => resetUserPassword(user.email)} replace color="secondary">
                      <FontAwesomeIcon icon="sync" />
                      &nbsp;
                      <span className="d-none d-md-inline">
                        <Translate contentKey="userManagement.resetPassword">Reset Password</Translate>
                      </span>
                    </Button>
                  </Col>
                }
                
              </Row>
            </ValidatedForm>
          )}
        </Col>
      </Row>
    </div>
  );
};

export default UserManagementUpdate;
