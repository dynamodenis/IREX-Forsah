import React, { useState, useEffect } from 'react';
import { Link, useLocation, useNavigate } from 'react-router-dom';
import { Badge, Button, Table, Tooltip } from 'reactstrap';
import { Translate, getSortState } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faSort, faSortUp, faSortDown, faCheck, faBan } from '@fortawesome/free-solid-svg-icons';
import { ASC, DESC, SORT } from 'app/shared/util/pagination.constants';
import { overrideSortStateWithQueryParams } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntities } from './survey.reducer';
import { SURVEY_TYPE_DISPLAY } from 'app/config/constants';

export const Survey = () => {
  const dispatch = useAppDispatch();

  const pageLocation = useLocation();
  const navigate = useNavigate();

  const [sortState, setSortState] = useState(overrideSortStateWithQueryParams(getSortState(pageLocation, 'id'), pageLocation.search));
  const [tooltipInstitutionOpen, setTooltipInstitutionOpen] = useState('');

  const toggleTooltipInstitution = (name) => {
    if (tooltipInstitutionOpen === name) {
      setTooltipInstitutionOpen('');
    } else {
      setTooltipInstitutionOpen(name);
    }
  };

  const surveyList = useAppSelector(state => state.survey.entities);
  const loading = useAppSelector(state => state.survey.loading);

  const getAllEntities = () => {
    dispatch(getEntities());
  };

  const sortEntities = () => {
    getAllEntities();
    const endURL = `?sort=${sortState.sort},${sortState.order}`;
    if (pageLocation.search !== endURL) {
      navigate(`${pageLocation.pathname}${endURL}`);
    }
  };

  useEffect(() => {
    sortEntities();
  }, [sortState.order, sortState.sort]);

  const sort = p => () => {
    setSortState({
      ...sortState,
      order: sortState.order === ASC ? DESC : ASC,
      sort: p,
    });
  };

  const handleSyncList = () => {
    sortEntities();
  };

  const getSortIconByFieldName = (fieldName: string) => {
    const sortFieldName = sortState.sort;
    const order = sortState.order;
    if (sortFieldName !== fieldName) {
      return faSort;
    } else {
      return order === ASC ? faSortUp : faSortDown;
    }
  };

  const navigateTo = (value) => {
    navigate(value);
  };

  return (
    <div>
      <h1 className="bordered" id="survey-heading" data-cy="SurveyHeading">
        <Translate contentKey="irexForsahApp.survey.home.title">Surveys</Translate>
      </h1>
      <div className="spacer20"/>
        <div className="d-flex justify-content-end">
          <Button className="me-2" color="info" onClick={handleSyncList} disabled={loading}>
            <FontAwesomeIcon icon="sync" spin={loading} />{' '}
            <Translate contentKey="irexForsahApp.survey.home.refreshListLabel">Refresh List</Translate>
          </Button>
        </div>

      <div className="table-responsive">
        {surveyList && surveyList.length > 0 ? (
          <Table responsive>
            <thead>
              <tr>
                <th className="hand" onClick={sort('name')}>
                  <Translate contentKey="irexForsahApp.survey.name">Name</Translate>{' '}
                  <FontAwesomeIcon icon={getSortIconByFieldName('name')} />
                </th>
                <th onClick={sort('type')}  style={{minWidth: '170px'}}>
                  <Translate contentKey="irexForsahApp.survey.type">Type</Translate> <FontAwesomeIcon icon="sort" />
                </th>
                <th onClick={sort('activated')}>
                  <Translate contentKey="irexForsahApp.survey.activated">Activated</Translate> <FontAwesomeIcon icon="sort" />
                </th>
                <th>
                  <Translate contentKey="irexForsahApp.survey.institution">Institution</Translate> <FontAwesomeIcon icon="sort" />
                </th>
                <th />
              </tr>
            </thead>
            <tbody>
              {surveyList.map((survey, i) => (
                <tr key={`entity-${i}`} data-cy="entityTable">
                  <td className='table-principal-text'>{survey.name}</td>
                  <td><span className={`table-badge ${survey.type == 'data_collection' ? 'color-1' : 'color-2'}`}>{SURVEY_TYPE_DISPLAY[survey.type]} </span></td>

                  <td style={{minWidth: '120px'}} className='table-column-tags'>
                    { survey.activated ?
                      <span className='table-tag active'><FontAwesomeIcon icon={faCheck} /></span> :
                      <span className='table-tag deactivated'><FontAwesomeIcon icon={faBan} /></span>
                    }
                  </td>

                  <td className='table-column-tags'>
                    {survey.institutions
                      ? survey.institutions.map((val, j) => (

                          <span key={j} className='table-tag' onClick={() => navigateTo(`/institution/${val.id}`)} id={`srv-${survey.id}-insti-${val.id}`}>
                            {val.acronym}
                            <Tooltip target={`srv-${survey.id}-insti-${val.id}`} placement="top"
                              autohide={true} flip={true} toggle={() => toggleTooltipInstitution(`srv-${survey.id}-insti-${val.id}`)}
                              isOpen={tooltipInstitutionOpen === `srv-${survey.id}-insti-${val.id}`}>
                              {val.name}
                            </Tooltip>
                          </span>
                        ))
                      : null}
                  </td>
                  
                  <td className="table-buttons-column background-f2">

                  <div className="table-buttons-wrapper">
                    
                    <span className='pointer view' onClick={() => navigateTo(`/usersHome/survey/${survey.id}`)}> 
                      <img src="/content/images/icons/eye-icon.svg" alt="view icon"/> 
                      <Translate contentKey="entity.action.view">View</Translate>
                    </span>

                    <span className='pointer edit' onClick={() => navigateTo(`/usersHome/survey/${survey.id}/edit`)}> 
                      <img src="/content/images/icons/pencil-icon.svg" alt="edit icon"/> 
                      <Translate contentKey="entity.action.edit">Edit</Translate>
                    </span>
                    
                      {/* <Button
                        onClick={() => (window.location.href = `/survey/${survey.id}/delete`)}
                        color="danger"
                        size="sm"
                        data-cy="entityDeleteButton"
                      >
                        <FontAwesomeIcon icon="trash" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.delete">Delete</Translate>
                        </span>
                      </Button> */}
                    </div>

                  </td>
                </tr>
              ))}
            </tbody>
          </Table>
        ) : (
          !loading && (
            <div className="alert alert-warning">
              <Translate contentKey="irexForsahApp.survey.home.notFound">No Surveys found</Translate>
            </div>
          )
        )}
      </div>
    </div>
  );
};

export default Survey;
