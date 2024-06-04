import React from "react";
import ScoringMatrix from "./tables/scoring-matix";
import { Translate } from "react-jhipster";
import { Col, Row } from "reactstrap";


const TABLES_TYPES = {
  SCORING_MATRIX: 'SCORING_MATRIX',
  BANDING_CRITERIA: 'BANDING_CRITERIA',
  REVIEW_TEMPLATE: 'REVIEW_TEMPLATE',
};


export const Tables = () => {
  const [tableSelected, setTableSelected] = React.useState(TABLES_TYPES.SCORING_MATRIX);
  
  return (
    <div className="validation-wrapper">

      <div className="div-bordered">
        <Row>
          <Col md={9}>
            { tableSelected === TABLES_TYPES.SCORING_MATRIX && <h1><Translate contentKey="irexForsahApp.tables.scoringMatrix.title"/></h1> }
            { tableSelected === TABLES_TYPES.BANDING_CRITERIA && <h1><Translate contentKey="irexForsahApp.tables.bandingCriteria.title"/></h1> }
            { tableSelected === TABLES_TYPES.REVIEW_TEMPLATE && <h1><Translate contentKey="irexForsahApp.tables.reviewTemplate.title"/></h1> }           
          </Col>

          <Col>
            <div className="d-flex justify-content-end">
              <select className="form-select" onChange={(event) => setTableSelected(event.target.value)}>
                <option value={TABLES_TYPES.SCORING_MATRIX}><Translate contentKey="irexForsahApp.tables.scoringMatrix.title"/></option>
                <option value={TABLES_TYPES.BANDING_CRITERIA}><Translate contentKey="irexForsahApp.tables.bandingCriteria.title"/></option>
                <option value={TABLES_TYPES.REVIEW_TEMPLATE}><Translate contentKey="irexForsahApp.tables.reviewTemplate.title"/></option>
              </select>
            </div>
          </Col>
        </Row>
      </div>
      
      <div className="spacer20"/>

      <div style={{height: '100%'}}>
        { tableSelected === TABLES_TYPES.SCORING_MATRIX && <ScoringMatrix /> }

        { tableSelected === TABLES_TYPES.BANDING_CRITERIA && <div>Banding Criteria Table under construction...</div> }

        { tableSelected === TABLES_TYPES.REVIEW_TEMPLATE && <div>Review Template Table under construction...</div> }
      </div>
    </div>

  );
};

export default Tables;
