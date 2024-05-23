import React, {useState, useEffect} from 'react';
import Survey from "./types"
import {Translate, translate} from 'react-jhipster';
import {useAppSelector, useAppDispatch} from "app/config/store";
import { Row, Collapse, Button} from 'reactstrap';
import 'bootstrap/dist/css/bootstrap.min.css';
import {getUserSurveys, userHomeSlice, getTempEditLink } from "app/modules/usersHome/user-home.reducer"; // Import Bootstrap CSS
import { SURVEYTODO_STATUS } from 'app/config/constants';
import LoadingSpinner from 'app/shared/components/LoadingSpinner';

export const DataCollection = () => {
  const dispatch = useAppDispatch();
  const isAuthenticated = useAppSelector(state => state.authentication.isAuthenticated);
  const loginError = useAppSelector(state => state.authentication.loginError);
  const account = useAppSelector(state => state.authentication.account);
  const userSurveys = useAppSelector(state => state.userHomeSlice.surveys);

  const loadingLink = useAppSelector(state => state.userHomeSlice.loadingLink);
  const linkSuccess = useAppSelector(state => state.userHomeSlice.linkSuccess);
  const tempEditLink = useAppSelector(state => state.userHomeSlice.tempEditLink);

  const [tempLinkRequested, setTempLinkRequested] = useState(false);

  const [collapseIsOpen, setCollapseIsOpen] = useState([]);

  
  const [messageFromBE, setMessageFromBE] = useState('');
  const [pingMessage, setPingMessage] = useState('');
  let eventSource;

  const toggleCollapse = (index) => {
    let collapseCopy = [...collapseIsOpen];
    collapseCopy[index] = !collapseCopy[index];
    setCollapseIsOpen(collapseCopy);
  }

  useEffect(() => {
    if (account && account.login) {
      // dispatch(getUserSurveys(account.login));
      searchSurveys();
    }
  }, [account]);

  const searchSurveys = () => {
    if (account && account.login) {
      console.log(" ############################ searching surveys ############################");
      dispatch(getUserSurveys(account.login));
    }
  }

  useEffect(() => {

    const connectSSE = () => {
      eventSource = new EventSource('/api/replies/stream');

      // eventSource.onmessage = (event) => {
      //     const updatedSurvey = JSON.parse(event.data);
      //     console.log(" ############################ updatedSurvey ############################", updatedSurvey);
      //     searchSurveys();
      //     // setSurveys((prevSurveys) => 
      //     //     prevSurveys.map((survey) =>
      //     //         survey.id === updatedSurvey.id ? updatedSurvey : survey
      //     //     )
      //     // );
      // };

      // eventSource.addEventListener('init', (event) => {
      //   setInitMessage(event.data);
      // });

      eventSource.addEventListener('ping', (event) => {
          setPingMessage(event.data);
      });

      eventSource.addEventListener('koboResponseReceived', (event) => {
          console.log(" ############################ koboResponseReceived  ---------->", event.data);
          setMessageFromBE(event.data);
          searchSurveys();
      });

      // eventSource.onerror = (error) => {
      //   console.error('EventSource failed: ', error);
      //   // Intentar reconectar después de un tiempo
      //   setTimeout(() => {
      //       const newEventSource = new EventSource('/api/replies/stream');
      //       newEventSource.onmessage = eventSource.onmessage;
      //       newEventSource.addEventListener('ping', (event) => {
      //           setPingMessage(event.data);
      //       });
      //       newEventSource.addEventListener('koboResponseReceived', (event) => {
      //         setMessageFromBE(event.data);
      //         console.log(" ############################ updatedSurvey  ---------->", event.data);
      //         searchSurveys();
      //       });
      //       newEventSource.onerror = eventSource.onerror;
      //   }, 5000); // Espera 5 segundos antes de intentar reconectar
      // };

      eventSource.onerror = (error) => {
        console.error('EventSource failed: ', error);
        eventSource.close();
        setTimeout(connectSSE, 5000); // Intentar reconectar después de 5 segundos
    };




  };

  connectSSE();

  return () => {
      if (eventSource) {
          eventSource.close();
      }
  };
  }, []);



  // Group surveys by institution
  const surveysByInstitution = userSurveys.reduce((acc, surveyGroup: Survey[]) => {
    surveyGroup.forEach(survey => {
      const {institutionName} = survey;
      if (!acc[institutionName]) {
        acc[institutionName] = [];
      }
      acc[institutionName].push(survey);
    });
    return acc;
  }, {} as { [key: string]: Survey[] });

  const getTempLinkEdit = (surveyKoboId, replyKoboId) => {
    setTempLinkRequested(true);
    dispatch(getTempEditLink({surveyKoboId, replyKoboId}));
  }

  useEffect(() => {
    if (tempLinkRequested) {
      if (loadingLink == false && linkSuccess && tempEditLink) {
        setTempLinkRequested(false);
        window.open(tempEditLink, '_blank');
      }
    }
  }, [tempEditLink]);

  return (
    <div>
    {isAuthenticated && account && (
      <div>
      <h1 className="bordered">
        <Translate contentKey="global.form.dataCollection.title"/>
      </h1>

      { loadingLink && <LoadingSpinner message={translate('irexForsahApp.dataValidation.messages.loadingTempLink') } /> }

        <Row>
        <p>BE message: <strong>{messageFromBE}</strong></p>
        <p>PING: {pingMessage}</p>
          <div className="col banner">
            <p><span ><Translate contentKey="main.welcome"  interpolate={{login: account.login}}>Welcome !
                  Below are the survey forms assigned to you.
                  Forms marked as 'pending' are awaiting your input. Remember, when you complete a form, its status will change to
                  'answered'.
                  When you fill out the "Step 1" form of a section, the information submitted will be automatically retrieved
                  and populated into the corresponding "Step 2" form of the same section.
                  This means that you don't need to re-enter the same information when progressing to the next step</Translate></span></p>
          </div>
        </Row>

        {Object.entries(surveysByInstitution).map(([institution, surveys], index) => (
          <div key={institution} className="card survey-card my-3 mb-5">
            <div className="card-header" onClick={() => toggleCollapse(index)}>
              <h3 className="pt-2">Institution: {institution}</h3>
            </div>

            <Collapse isOpen={collapseIsOpen[index]}>
              <div className="card-body sub-heading pb-1 pt-4">
                <div className="row mb-3">
                  <div className="col">Survey</div>
                  <div className="col">Status</div>
                  <div className="col">Comments</div>
                </div>
              </div>
              <div className="card-body pb-1 pt-4 border-0">
              {(surveys as Survey[]).map((survey, index) => (
                <div key={`${survey.institutionName}-${survey.surveyName}-${index}`} className="row mb-3">
                  <div className="col">
                    <h5>

                      {survey.status === SURVEYTODO_STATUS.PENDING ? (
                        <a href={`${survey.link}`} target="_blank" rel="noopener noreferrer">
                          {survey.surveyName}
                        </a>
                      ) : (
                        survey.status === SURVEYTODO_STATUS.REJECTED ? (
                          <Button color="link" onClick={() => getTempLinkEdit(survey.surveyKoboIdStr, survey.replyKoboId)}>
                            {survey.surveyName}
                          </Button>
                        ) : (
                          <span>{survey.surveyName}</span>
                        )
                      )}

                    </h5>
                  </div>
                  <div className="col">
                    <p>{survey.status}</p>
                  </div>
                  <div className="col">
                    <p>{survey.comment}</p>
                  </div>
                </div>
              ))}
            </div>
            </Collapse>
          </div>
        ))}
      </div>
    )}
    </div>
  )
}
export default DataCollection;
