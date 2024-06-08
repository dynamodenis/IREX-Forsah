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
    dispatch(
      getEntities({
        sort: `${sortState.sort},${sortState.order}`,
      }),
    );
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
                <th onClick={sort('type')}>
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
                  <td>{survey.name}</td>
                  <td><Badge color="info">{SURVEY_TYPE_DISPLAY[survey.type]} </Badge></td>
                  <td style={{minWidth: '120px'}}>
                    { survey.activated ? 
                      <Badge color="success"><FontAwesomeIcon icon={faCheck} /></Badge> : 
                      <Badge color="secondary"><FontAwesomeIcon icon={faBan} /></Badge>
                    }
                  </td>
                  <td>
                    {survey.institutions
                      ? survey.institutions.map((val, j) => (
                          <span key={j}>
                            <Link to={`/institution/${val.id}`} id={`srv-${survey.id}-insti-${val.id}`} > {val.acronym} </Link>
                            {j === survey.institutions.length - 1 ? '' : ', '}

                            <Tooltip target={`srv-${survey.id}-insti-${val.id}`} placement="top" 
                              autohide={true} flip={true} toggle={() => toggleTooltipInstitution(`srv-${survey.id}-insti-${val.id}`)} 
                              isOpen={tooltipInstitutionOpen == `srv-${survey.id}-insti-${val.id}`}>
                              {val.name}
                            </Tooltip>
                          </span>
                        ))
                      : null}
                  </td>
                  <td className="text-end">
                    <div className="btn-group flex-btn-group-container">
                      <Button tag={Link} to={`/usersHome/survey/${survey.id}`} color="info" size="sm" data-cy="entityDetailsButton">
                        <FontAwesomeIcon icon="eye" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.view">View</Translate>
                        </span>
                      </Button>
                      <Button tag={Link} to={`/usersHome/survey/${survey.id}/edit`} color="primary" size="sm" data-cy="entityEditButton">
                        <FontAwesomeIcon icon="pencil-alt" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.edit">Edit</Translate>
                        </span>
                      </Button>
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
