import React, { useState, useEffect } from 'react';
import { Link, useLocation, useNavigate } from 'react-router-dom';
import { Button, Table } from 'reactstrap';
import { Translate, getSortState, translate } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faSort, faSortUp, faSortDown, faCheckSquare } from '@fortawesome/free-solid-svg-icons';
import { ASC, DESC, SORT } from 'app/shared/util/pagination.constants';
import { overrideSortStateWithQueryParams } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntities } from './institution.reducer';
import {hasAnyAuthority} from "app/shared/auth/private-route";
import {AUTHORITIES} from "app/config/constants";

export const Institution = () => {
  const dispatch = useAppDispatch();

  const pageLocation = useLocation();
  const navigate = useNavigate();

  const [sortState, setSortState] = useState(overrideSortStateWithQueryParams(getSortState(pageLocation, 'id'), pageLocation.search));

  const institutionList = useAppSelector(state => state.institution.entities);
  const loading = useAppSelector(state => state.institution.loading);
  const account = useAppSelector(state => state.authentication.account);

  const {from} = pageLocation.state || {from: {pathname: '/', search: pageLocation.search}};
  const isAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities,
    [AUTHORITIES.ADMIN, AUTHORITIES.IREX_ADMIN]));
  const isTVETAdmin = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities,
    [AUTHORITIES.TVET_ADMIN]));
  const isUser = useAppSelector(state => hasAnyAuthority(state.authentication.account.authorities,
    [AUTHORITIES.USER]));

  useEffect(() => {
    getAllEntities()
  }, [account]);

  const getAllEntities = () => {
    // dispatch(
    //   getEntities({
    //     sort: `${sortState.sort},${sortState.order}`,
    //   }),
    // );
    if (account && account.login) {
      dispatch(getEntities(account.login));
    }
  };

  // const sortEntities = () => {
  //   getAllEntities();
  //   const endURL = `?sort=${sortState.sort},${sortState.order}`;
  //   if (pageLocation.search !== endURL) {
  //     navigate(`${pageLocation.pathname}${endURL}`);
  //   }
  // };

  // useEffect(() => {
  //   sortEntities();
  // }, [sortState.order, sortState.sort]);

  const sort = p => () => {
    setSortState({
      ...sortState,
      order: sortState.order === ASC ? DESC : ASC,
      sort: p,
    });
  };

  const handleSyncList = () => {
    // sortEntities();
    getAllEntities();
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
      <h1 className="bordered" id="institution-heading" data-cy="InstitutionHeading">
        <Translate contentKey="irexForsahApp.institution.home.title"/>
      </h1>
      <div className="spacer20"/>
      <div className="d-flex justify-content-end">
        <Button className="me-2" color="info" onClick={handleSyncList} disabled={loading}>
          <FontAwesomeIcon icon="sync" spin={loading} />{' '}
          <Translate contentKey="irexForsahApp.institution.home.refreshListLabel">Refresh List</Translate>
        </Button>
        {  isAdmin &&
          <Link to="/institution/new" className="btn btn-primary jh-create-entity" id="jh-create-entity" data-cy="entityCreateButton">
            <FontAwesomeIcon icon="plus" />
            &nbsp;
            <Translate contentKey="irexForsahApp.institution.home.createLabel">Create new Institution</Translate>
          </Link>
        }

      </div>

      <div className="table-responsive">
        {institutionList && institutionList.length > 0 ? (
          <Table responsive>
            <thead>
            <tr>
              {/* <th className="hand" onClick={sort('id')}>
                  <Translate contentKey="irexForsahApp.institution.id">ID</Translate>{' '}
                  <FontAwesomeIcon icon={getSortIconByFieldName('id')} />
                </th> */}
              <th >
                <Translate contentKey="irexForsahApp.institution.logo">Logo</Translate>
              </th>
              <th className="hand" onClick={sort('name')}>
                <Translate contentKey="irexForsahApp.institution.name">Name</Translate>{' '}
                <FontAwesomeIcon icon={getSortIconByFieldName('name')}/>
              </th>
              <th className="hand" onClick={sort('acronym')}>
                <Translate contentKey="irexForsahApp.institution.acronym">Name</Translate>{' '}
                <FontAwesomeIcon icon={getSortIconByFieldName('acronym')}/>
              </th>
              <th className="hand">
                <Translate contentKey="irexForsahApp.institution.region">Region</Translate>{' '}
              </th>
              <th className="hand" onClick={sort('comment')}>
                <Translate contentKey="irexForsahApp.institution.commentTable">Comment</Translate>{' '}
                <FontAwesomeIcon icon={getSortIconByFieldName('comment')}/>
              </th>
              <th/>
            </tr>
            </thead>
            <tbody>
            {institutionList.map((institution, i) => (
              <tr key={`entity-${i}`} data-cy="entityTable">
                {/* <td>
                    <Button tag={Link} to={`/institution/${institution.id}`} color="link" size="sm">
                      {institution.id}
                    </Button>
                  </td> */}
                  <td className="image-cell">
                    <div className="table-image-container">
                      {institution.logo ? (
                          <img src={`data:image/png;base64,${institution.logo}`} alt={translate('irexForsahApp.institution.logo')}/>
                      ) : (
                          <img src='/content/images/NoImage.webp' alt={translate('irexForsahApp.institution.noImage')}/>
                      )} 
                    </div>
                  </td>
                  <td>{institution.name}</td>
                  <td>{institution.acronym}</td>
                  <td>{institution.region?.name} {institution.governorate ? ' | ' + institution.governorate.name : ''}</td>
                  <td>{institution.comment}</td>
                  <td className="text-end">
                    <div className="btn-group flex-btn-group-container">
                      <Button tag={Link} to={`/usersHome/institution/${institution.id}`} color="info" size="sm" data-cy="entityDetailsButton">
                        <FontAwesomeIcon icon="eye" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.view">View</Translate>
                        </span>
                      </Button>
                      <Button tag={Link} to={`/institution/${institution.id}/edit`} color="primary" size="sm" data-cy="entityEditButton">
                        <FontAwesomeIcon icon="pencil-alt" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.edit">Edit</Translate>
                        </span>
                      </Button>

                      <Button
                        onClick={() => navigate(`/usersHome/institution/${institution.id}/survey-to-dos`)}
                        color="secondary"
                        size="sm"
                        data-cy="entitySurveyToDosButton"
                      >
                        <FontAwesomeIcon icon={faCheckSquare} /> {' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="irexForsahApp.institution.buttonSurveyToDo">Survey ToDos</Translate>
                        </span>
                      </Button>

                      {isAdmin &&
                          <Button
                            onClick={() => (window.location.href = `/institution/${institution.id}/delete`)}
                            color="danger"
                            size="sm"
                            data-cy="entityDeleteButton"
                          >
                            <FontAwesomeIcon icon="trash" />{' '}
                            <span className="d-none d-md-inline">
                              <Translate contentKey="entity.action.delete">Delete</Translate>
                            </span>
                          </Button>
                      }

                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </Table>
        ) : (
          !loading && (
            <div className="alert alert-warning">
              <Translate contentKey="irexForsahApp.institution.home.notFound">No Institutions found</Translate>
            </div>
          )
        )}
      </div>
    </div>
  );
};

export default Institution;
