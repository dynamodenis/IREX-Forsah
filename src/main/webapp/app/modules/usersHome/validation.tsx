import { useAppDispatch, useAppSelector } from 'app/config/store';
import React, { useEffect, useState } from 'react';
import {Translate, translate} from 'react-jhipster';
import { Row, Collapse, Table, Button, Badge, Tooltip, Modal, ModalHeader, ModalBody, Input, ModalFooter, Label, Alert} from 'reactstrap';
import { getRepliesToReview, getTempViewLink, approveReply, rejectReply, setTempViewLink} from 'app/modules/usersHome/data-validation.reducer';
import LoadingSpinner from 'app/shared/components/LoadingSpinner';
import { SURVEYTODO_STATUS_DISPLAY_VALIDATION, SURVEY_TYPE } from 'app/config/constants';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faCheck, faBan, faWarning, faComment } from '@fortawesome/free-solid-svg-icons';
import { toast } from 'react-toastify';


export const Validation = () => {
  const dispatch = useAppDispatch();

  const [collapseIsOpen, setCollapseIsOpen] = useState([]);
  const [tooltipIsOpen, setTooltipIsOpen] = useState([]);
  const [modalIsOpen, setModalIsOpen] = useState(false);
  const [reviewAction, setReviewAction] = useState("");
  const [modalActionPlaceholder, setModalActionPlaceholder] = useState("");
  const [modalDataSelected, setModalDataSelected] = useState("");
  const [modalActionComments, setModalActionComments] = useState("");
  const [todoIdSelected, setTodoIdSelected] = useState(0);
  const [showAlertComentInModal, setShowAlertComentInModal] = useState(false);

  const [modalCommentIsOpen, setModalCommentIsOpen] = useState(false);
  const [modalReviewComentText, setModalReviewComentText] = useState("");

  const [updateDispached, setUpdateDispached] = useState(false);


  const account = useAppSelector(state => state.authentication.account);
  const itemsToReview = useAppSelector(state => state.dataValidationReducer.entities);
  const loadingLink = useAppSelector(state => state.dataValidationReducer.loadingLink);
  const loading = useAppSelector(state => state.dataValidationReducer.loading);
  const linkSuccess = useAppSelector(state => state.dataValidationReducer.linkSuccess);
  const tempViewLink = useAppSelector(state => state.dataValidationReducer.tempViewLink);
  const updateSuccess = useAppSelector(state => state.dataValidationReducer.updateSuccess);
  const updating = useAppSelector(state => state.dataValidationReducer.updating);
  const message = useAppSelector(state => state.dataValidationReducer.message);
  const errorMessage = useAppSelector(state => state.dataValidationReducer.errorMessage);

  const REVIEW_ACTIONS = {
    REJECT: 'reject',
    APPROVE: 'approve'
  };

  useEffect(() => {
    if (account && account.login) {
      handleSyncList();
    }
  }, [account]);

  useEffect(() => {
    if (itemsToReview.length > 0) {
      setCollapseIsOpen(itemsToReview.map(() => false));

      let tooltipsStatus = [];
      itemsToReview.forEach((item) => {
        item.details.forEach((detail) => {
          tooltipsStatus.push({id: 'app-' + detail.todoReplyId, status: false});
          tooltipsStatus.push({id: 'rej-' + detail.todoReplyId, status: false});
        });
      });
      setTooltipIsOpen(tooltipsStatus);
    }
  }, [itemsToReview]);

  const toggleCollapse = (index) => {
    let collapseCopy = [...collapseIsOpen];
    collapseCopy[index] = !collapseCopy[index];
    setCollapseIsOpen(collapseCopy);
  }

  const toggleTooltip = (replyId) => {
    let tooltipsCopy = [...tooltipIsOpen];
    let index = tooltipsCopy.findIndex(tooltip => tooltip.id == replyId);
    tooltipsCopy[index].status = !tooltipsCopy[index].status;
    setTooltipIsOpen(tooltipsCopy);
  }

  const getTempLinkView = (surveyKoboId, replyKoboId) => {
    dispatch(getTempViewLink({surveyKoboId, replyKoboId}));
  }

  useEffect(() => {
    if (loadingLink == false && linkSuccess && tempViewLink) {
      window.open(tempViewLink, '_blank');
      dispatch(setTempViewLink(''));
    }
  }, [tempViewLink]);

  const handleSyncList = () => {
    dispatch(getRepliesToReview());
  }
  // const calculateFilesCount = (attachments) => {
  //   let count = 0;
  //   attachments.forEach(attachment => {
  //     count += attachment.files.length;
  //   });
  //   return count;
  // }

  const openModal = (action, todoId, surveyName, replyDate, replySubmmitter) => {
    setModalActionComments("");
    setShowAlertComentInModal(false);
    setReviewAction(action);
    setModalActionPlaceholder(translate(`irexForsahApp.dataValidation.modal.${action}.placeholder`));
    const subtitle = translate('irexForsahApp.dataValidation.modal.subtitle', {surveyName: surveyName, replySubmmitter: replySubmmitter, replyDate: replyDate});
    setModalDataSelected(subtitle.props.dangerouslySetInnerHTML.__html);

    setTodoIdSelected(todoId);
    setModalIsOpen(true);
  }

  const confirmAction = () => {
    setShowAlertComentInModal(false);
    if (reviewAction == REVIEW_ACTIONS.REJECT && modalActionComments.length == 0) {
      setShowAlertComentInModal(true);
      return;
    }
    if (reviewAction == REVIEW_ACTIONS.APPROVE) {
      dispatch(approveReply({todoId: todoIdSelected, reviewComment: modalActionComments}));
    } else {
      dispatch(rejectReply({todoId: todoIdSelected, reviewComment: modalActionComments}));
    }
    setUpdateDispached(true);
  }

  useEffect(() => {
    if (updateDispached && updating == false && updateSuccess == false) {
      setUpdateDispached(false);
      toast.error(errorMessage);
    } else if (updateDispached && updating == false && updateSuccess == true) {
      setUpdateDispached(false);
      setModalIsOpen(false);
      toast.success(message);
      handleSyncList();
    }


  }, [updating, updateSuccess]);

  const openCommentModal = (surveyName, replyDate, replySubmmitter, reviewComment) => {
    const subtitle = translate('irexForsahApp.dataValidation.modal.subtitle', {surveyName: surveyName, replySubmmitter: replySubmmitter, replyDate: replyDate});
    setModalDataSelected(subtitle.props.dangerouslySetInnerHTML.__html);
    setModalReviewComentText(reviewComment);
    setModalCommentIsOpen(true);
  }


  return (
    <div className="validation-wrapper">

      <h1 className="bordered">
        <Translate contentKey="irexForsahApp.dataValidation.home.title"/>
      </h1>
      <div className="d-flex justify-content-end">
        <Button className="me-2" color="info" onClick={handleSyncList} disabled={loading}>
          <FontAwesomeIcon icon="sync" spin={loading} />{' '}
          <Translate contentKey="irexForsahApp.institution.home.refreshListLabel">Refresh List</Translate>
        </Button>
      </div>
      <div className="spacer20"/>

      { loadingLink && <LoadingSpinner message={translate('irexForsahApp.dataValidation.messages.loadingTempLink') } /> }

      { itemsToReview.map((item, index) => (
            <React.Fragment key={index}>
              <div className="card institution-card">
                <div className={`card-header ${collapseIsOpen[index] ? 'card-selected' : ''}`}
                  onClick={() => toggleCollapse(index)}>
                  <h2 className="pt-2 h2-with-circle bold">
                    {item.institutionName}
                    <Badge color="secondary" pill className="badge-custom">{item.details.length}</Badge>
                  </h2>
                </div>
              </div>

              <Collapse isOpen={collapseIsOpen[index]}>
                {/* Institution info */}
                <div className="card-body pb-1 pt-4 border-0">
                  <div className="row mb-3">
                    <div className="inst-info-label">{item.institutionAddress}</div>
                    <div className="inst-info">{item.institutionRegion}, {item.institutionGovernorate}</div>
                    <div className="spacer20"/>
                    <div className="col">
                      <div className="inst-info-label">
                        <Translate contentKey="irexForsahApp.dataValidation.infoTitles.contactName"/>
                      </div>
                      <div className="inst-info">{item.institutionContactName}</div>
                    </div>
                    <div className="col">
                      <div className="inst-info-label">
                      <Translate contentKey="irexForsahApp.dataValidation.infoTitles.contactNumber"/>
                      </div>
                      <div className="inst-info">{item.institutionPhone} / {item.institutionMobilePhone} / {item.institutionEmail}</div>
                    </div>
                  </div>
                </div>

                {/* Submitted surveys table */}
                <Table striped responsive className="survey-table">
                  <thead>
                    <tr>
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.submittedSurvey"/> </th>
                      {/* <th className='bold'> Attachments </th> */}
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.dataCollector"/> </th>
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.dateSubmitted"/> </th>
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.comment"/> </th>
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.status"/> </th>
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.dcForm"/></th>
                      <th className='bold'> <Translate contentKey="irexForsahApp.dataValidation.table.actions"/> </th>
                    </tr>
                  </thead>
                  <tbody>
                    {
                      item.details.map((detail, index) => (
                        <tr key={index}>
                          <td>
                            <Button color="link" onClick={() => getTempLinkView(detail.surveyKoboId, detail.replyKoboId)}>
                              {detail.surveyName}
                            </Button>
                          </td>
                          {/* <td>{calculateFilesCount(detail.attachments)} Files</td> */}
                          <td>{detail.replySubmmitter}</td>
                          <td>{detail.replyDate}</td>
                          <td className="justify-content-center">
                            {
                              detail.replyReviewComment && detail.replyReviewComment != '' ? (
                                <>
                                  <FontAwesomeIcon icon={faComment} style={{color: '#a9c8c8', cursor: 'pointer'}}
                                    onClick={() => openCommentModal(detail.surveyName, detail.replyDate, detail.replySubmmitter, detail.replyReviewComment)}/>
                                </>
                              ) : (
                                <p className="small-text">No comment</p> )
                            }
                          </td>
                          <td>
                            <Badge color='info'>
                              {SURVEYTODO_STATUS_DISPLAY_VALIDATION[detail.todoStatus]}
                            </Badge>
                          </td>
                          <td>
                            {
                              detail.dataCollection_SurveyKoboId != null && detail.dataCollection_SurveyKoboId != '' &&
                              detail.dataCollection_ReplyKoboId != null && detail.dataCollection_ReplyKoboId > 0 && (
                                <Button color="link" onClick={() => getTempLinkView(detail.dataCollection_SurveyKoboId, detail.dataCollection_ReplyKoboId)}>
                                  {detail.dataCollection_SurveyName}
                                </Button>
                              )
                            }
                          </td>
                          <td>
                            <span className="status approved hand" id={'approveButton-' + detail.todoReplyId}
                              onClick={() => openModal(REVIEW_ACTIONS.APPROVE, detail.todoId, detail.surveyName, detail.replyDate, detail.replySubmmitter)}/>

                            <Tooltip autohide={true} flip={true} target={'approveButton-' + detail.todoReplyId}
                              isOpen={tooltipIsOpen.find(t => t.id == 'app-' + detail.todoReplyId && t.status) }
                              toggle={() => toggleTooltip('app-' + detail.todoReplyId)} >
                              Approve this submission
                            </Tooltip>


                            <span className="status rejected hand" id={'rejectButton-' + detail.todoReplyId}
                              onClick={() => openModal(REVIEW_ACTIONS.REJECT, detail.todoId, detail.surveyName, detail.replyDate, detail.replySubmmitter)}/>

                            <Tooltip autohide={true} flip={true} target={'rejectButton-' + detail.todoReplyId}
                              isOpen={tooltipIsOpen.find(t => t.id == 'rej-' + detail.todoReplyId && t.status) }
                              toggle={() => toggleTooltip('rej-' + detail.todoReplyId)} >
                              Reject this submission
                            </Tooltip>
                          </td>
                        </tr>
                      ))
                    }
                  </tbody>
                </Table>

              </Collapse>
            </React.Fragment>
        ))
      }

      <Modal isOpen={modalIsOpen} backdrop={true} size={`${reviewAction == REVIEW_ACTIONS.REJECT ? 'lg' : ''}`}>
        <ModalHeader>
          {reviewAction == REVIEW_ACTIONS.APPROVE && (
            <>
              <span className="status approved" />
              <Translate contentKey="irexForsahApp.dataValidation.modal.approve.title"/>
            </>)
          }

          {reviewAction == REVIEW_ACTIONS.REJECT && (
            <>
              <span className="status rejected" /> {' '}
              <Translate contentKey="irexForsahApp.dataValidation.modal.reject.title"/>
            </>)
          }
        </ModalHeader>
        <ModalBody>
          <p><Label dangerouslySetInnerHTML={{ __html: modalDataSelected }} /></p>
          <Label style={{marginTop: 10}}>
            <Translate contentKey="irexForsahApp.dataValidation.modal.commentsTitle"/>
          </Label>
          <Input
            type="textarea"
            placeholder={modalActionPlaceholder}
            rows={5}
            onChange={(e) => setModalActionComments(e.target.value)}
          />

          {showAlertComentInModal &&  (
            <Alert color="danger"  style={{marginTop: 10}}>
              <FontAwesomeIcon icon={faWarning} /> {' '}
              <Translate contentKey="irexForsahApp.dataValidation.modal.reject.alert"/>
            </Alert> )
          }
        </ModalBody>

        <ModalFooter className="justify-content-between">
          <Button color={`${reviewAction == REVIEW_ACTIONS.REJECT ? 'danger' : 'primary'}`} onClick={confirmAction}>
            <FontAwesomeIcon icon={reviewAction == REVIEW_ACTIONS.REJECT ? faBan : faCheck} /> {' '}
            <Translate contentKey={`irexForsahApp.dataValidation.modal.${reviewAction}.button`}/>
          </Button>

          <Button color="secondary" onClick={() => setModalIsOpen(false)}>
            <Translate contentKey="irexForsahApp.dataValidation.modal.close"/>
          </Button>
        </ModalFooter>
      </Modal>


      <Modal isOpen={modalCommentIsOpen} backdrop={true} size='lg'>
        <ModalHeader>
          <FontAwesomeIcon icon={faComment} /> {' '} Review comments
        </ModalHeader>
        <ModalBody>
          <Label dangerouslySetInnerHTML={{ __html: modalDataSelected }} />

          <Alert color="secondary">
            <em><Label dangerouslySetInnerHTML={{ __html: modalReviewComentText }} /></em>
          </Alert>
        </ModalBody>

        <ModalFooter>
          <Button color="secondary" onClick={() =>  setModalCommentIsOpen(false)}>
            <Translate contentKey="irexForsahApp.dataValidation.modal.close"/>
          </Button>
        </ModalFooter>
      </Modal>


    </div>
  );
}
export default Validation;
