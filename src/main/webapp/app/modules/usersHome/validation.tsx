import React, { useState } from 'react';
import {Translate, translate} from 'react-jhipster';
import { Row, Collapse, Table} from 'reactstrap';

export const Validation = () => {

  const [isOpen, setIsOpen] = useState(false);
  const toggle = () => setIsOpen(!isOpen);

  return (
    <div className="validation-wrapper">

      <h1 className="bordered"><Translate contentKey="global.menu.institutionvalidation"/></h1>
      <div className="spacer20"/>

      <div className="card institution-card">
        <div className="card-header" onClick={toggle}>
          <h2 className="pt-2">Institution name</h2>
        </div>
      </div>

      <Collapse isOpen={isOpen}>
      {/* Institution info */}
        <div className="card-body pb-1 pt-4 border-0">
          <div className="row mb-3">
            <div className="inst-info-label">Institution Address/Location</div>
            <div className="inst-info">Address details, Number, City, Region, Country</div>
            <div className="spacer20"/>
            <div className="col">
              <div className="inst-info-label">Contact Name</div>
              <div className="inst-info">Contact name</div>
            </div>
            <div className="col">
              <div className="inst-info-label">Contact Number/Email</div>
              <div className="inst-info">Contact number</div>
            </div>
          </div>
        </div>

        {/* Submitted surveys table */}
        <Table striped responsive className="survey-table">
          <thead>
            <tr>
              <th>
                Submitted surveys
              </th>
              <th className="text-end">
                <a href="">Download All</a>
              </th>
              <th>
                Data Collector
              </th>
              <th>
                Date Sumbitted
              </th>
              <th>
                Status
              </th>
            </tr>
          </thead>
          <tbody>
          <tr>
            <td>Submitted Survey Name</td>
            <td className="text-end"><a href="">Download</a></td>
            <td>Data Collector Name</td>
            <td>04/09/2024</td>
            <td>
              <span className="status approved"/>
              <span className="status rejected"/>
            </td>
          </tr>
          </tbody>
        </Table>

        <div className="divider my-4 mx-3"/>

        {/* Approved surveys table */}
        <Table striped responsive className="survey-table">
          <thead>
            <tr>
              <th>
                Approved surveys
              </th>
              <th className="text-end">
                <a href="">Download All</a>
              </th>
              <th>
                Data Collector
              </th>
              <th>
                Date Sumbitted
              </th>
              <th>
                Status
              </th>
            </tr>
          </thead>
          <tbody>
          <tr>
            <td>Approved Survey Name</td>
            <td className="text-end"><a href="">Download</a></td>
            <td>Data Collector Name</td>
            <td>03/26/2024</td>
            <td>
              <span className="status approved"/>
              <span className="status rejected"/>
            </td>
          </tr>
          </tbody>
        </Table>

      </Collapse>


    </div>
  );
}
export default Validation;
