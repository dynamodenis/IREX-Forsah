import React, { useState, useEffect } from 'react';
import { Link, useLocation, useNavigate } from 'react-router-dom';
import { Button, Table } from 'reactstrap';
import { Translate, getSortState } from 'react-jhipster';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faSort, faSortUp, faSortDown } from '@fortawesome/free-solid-svg-icons';
import { ASC, DESC, SORT } from 'app/shared/util/pagination.constants';
import { overrideSortStateWithQueryParams } from 'app/shared/util/entity-utils';
import { useAppDispatch, useAppSelector } from 'app/config/store';

import { getEntities } from './reply-details.reducer';

export const ReplyDetails = () => {
  const dispatch = useAppDispatch();

  const pageLocation = useLocation();
  const navigate = useNavigate();

  const [sortState, setSortState] = useState(overrideSortStateWithQueryParams(getSortState(pageLocation, 'id'), pageLocation.search));

  const replyDetailsList = useAppSelector(state => state.replyDetails.entities);
  const loading = useAppSelector(state => state.replyDetails.loading);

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
      <h2 id="reply-details-heading" data-cy="ReplyDetailsHeading">
        <Translate contentKey="irexForsahApp.replyDetails.home.title">Reply Details</Translate>
        <div className="d-flex justify-content-end">
          <Button className="me-2" color="info" onClick={handleSyncList} disabled={loading}>
            <FontAwesomeIcon icon="sync" spin={loading} />{' '}
            <Translate contentKey="irexForsahApp.replyDetails.home.refreshListLabel">Refresh List</Translate>
          </Button>
          {/* <Link to="/reply-details/new" className="btn btn-primary jh-create-entity" id="jh-create-entity" data-cy="entityCreateButton">
            <FontAwesomeIcon icon="plus" />
            &nbsp;
            <Translate contentKey="irexForsahApp.replyDetails.home.createLabel">Create new Reply Details</Translate>
          </Link> */}
        </div>
      </h2>
      <div className="table-responsive">
        {replyDetailsList && replyDetailsList.length > 0 ? (
          <Table responsive>
            <thead>
              <tr>
                <th className="hand" onClick={sort('id')}>
                  <Translate contentKey="irexForsahApp.replyDetails.id">ID</Translate>{' '}
                  <FontAwesomeIcon icon={getSortIconByFieldName('id')} />
                </th>
                <th className="hand" onClick={sort('replyTxt')}>
                  <Translate contentKey="irexForsahApp.replyDetails.replyTxt">Reply Txt</Translate>{' '}
                  <FontAwesomeIcon icon={getSortIconByFieldName('replyTxt')} />
                </th>
                <th className="hand" onClick={sort('questionXPath')}>
                  <Translate contentKey="irexForsahApp.replyDetails.questionXPath">Question X Path</Translate>{' '}
                  <FontAwesomeIcon icon={getSortIconByFieldName('questionXPath')} />
                </th>
                <th>
                  <Translate contentKey="irexForsahApp.replyDetails.reply">Reply</Translate> <FontAwesomeIcon icon="sort" />
                </th>
                <th>
                  <Translate contentKey="irexForsahApp.replyDetails.question">Question</Translate> <FontAwesomeIcon icon="sort" />
                </th>
                <th />
              </tr>
            </thead>
            <tbody>
              {replyDetailsList.map((replyDetails, i) => (
                <tr key={`entity-${i}`} data-cy="entityTable">
                  <td>
                    <Button tag={Link} to={`/reply-details/${replyDetails.id}`} color="link" size="sm">
                      {replyDetails.id}
                    </Button>
                  </td>
                  <td>{replyDetails.replyTxt}</td>
                  <td>{replyDetails.questionXPath}</td>
                  <td>{replyDetails.reply ? <Link to={`/reply/${replyDetails.reply.id}`}>{replyDetails.reply.id}</Link> : ''}</td>
                  <td>
                    {replyDetails.question ? <Link to={`/question/${replyDetails.question.id}`}>{replyDetails.question.question}</Link> : ''}
                  </td>
                  <td className="text-end">
                    <div className="btn-group flex-btn-group-container">
                      <Button tag={Link} to={`/reply-details/${replyDetails.id}`} color="info" size="sm" data-cy="entityDetailsButton">
                        <FontAwesomeIcon icon="eye" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.view">View</Translate>
                        </span>
                      </Button>
                      {/* <Button tag={Link} to={`/reply-details/${replyDetails.id}/edit`} color="primary" size="sm" data-cy="entityEditButton">
                        <FontAwesomeIcon icon="pencil-alt" />{' '}
                        <span className="d-none d-md-inline">
                          <Translate contentKey="entity.action.edit">Edit</Translate>
                        </span>
                      </Button>
                      <Button
                        onClick={() => (window.location.href = `/reply-details/${replyDetails.id}/delete`)}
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
              <Translate contentKey="irexForsahApp.replyDetails.home.notFound">No Reply Details found</Translate>
            </div>
          )
        )}
      </div>
    </div>
  );
};

export default ReplyDetails;
