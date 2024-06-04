import React, {useEffect, useState} from 'react';
import Select from 'react-select';
import {getFilter} from './filter-component-reducer';
import {Button, Col, Row} from 'reactstrap';
import './filter.css';
import {useAppDispatch, useAppSelector} from "app/config/store";

interface FilterComponentProps {
  filterState: { selectedInstitutions: Number[]; selectedYears: number[]; institutions: any[]; years: any[] };
  handleFilterChange: (filter: { selectedInstitutions: Number[]; selectedYears: number[] }) => void;
}

const FilterComponent: React.FC<FilterComponentProps> = ({filterState, handleFilterChange}) => {
  const dispatch = useAppDispatch();
  const loginName = useAppSelector((state) => state.authentication.account.login);
  const {institutions = [], years = []} = filterState || {};


  const [selectedInstitutions, setSelectedInstitutions] = useState<number[]>([]);
  const [selectedYears, setSelectedYears] = useState<number[]>([]);
  const [pendingInstitutions, setPendingInstitutions] = useState<(number | string)[]>([]);
  const [pendingYears, setPendingYears] = useState<(number | string)[]>([]);

  useEffect(() => {
    dispatch(getFilter(loginName));
  }, [dispatch]);

  const handleInstitutionChange = (selectedOptions: any) => {
    if (selectedOptions.some((option: any) => option.value.id === 'all')) {
      if (selectedOptions.length === institutions.length + 1) {
        setPendingInstitutions([]);
      } else {
        setPendingInstitutions(institutions.map(institution => institution.id));
      }
    } else {
      setPendingInstitutions(selectedOptions.map((option: any) => option.value.id));
    }
  };

  const handleYearChange = (selectedOptions: any) => {
    if (selectedOptions.some((option: any) => option.value === 'all')) {
      if (selectedOptions.length === years.length + 1) {
        setPendingYears([]);
      } else {
        setPendingYears(years);
      }
    } else {
      setPendingYears(selectedOptions.map((option: any) => option.value));
    }
  };

  const handleApply = () => {
    setSelectedInstitutions(pendingInstitutions.filter(item => item !== 'all').map(item => Number(item)));
    setSelectedYears(pendingYears.filter(item => item !== 'all').map(item => Number(item)));
    handleFilterChange({
      selectedInstitutions: pendingInstitutions.filter(item => item !== 'all').map(item => Number(item)),
      selectedYears: pendingYears.filter(item => item !== 'all').map(item => Number(item))
    });
  };

  return (
    <div>
      <div className="filter-container">
        <div className="filter-select">
          <div className="filter-header">Institutions</div>
          <Select
            isMulti
            name="institutions"
            options={[{
              value: {id: 'all'},
              label: 'Select All'
            }, ...institutions.map(institution => ({value: institution, label: institution.name}))]}
            value={pendingInstitutions.includes('all') ? [{
              value: {id: 'all'},
              label: 'Select All'
            }, ...institutions.map(institution => ({
              value: institution,
              label: institution.name
            }))] : pendingInstitutions.map(id => ({
              value: {id},
              label: institutions.find(institution => institution.id === id).name
            }))}
            className="basic-multi-select"
            classNamePrefix="select"
            onChange={handleInstitutionChange}
            theme={theme => ({
              ...theme,
              colors: {
                ...theme.colors,
                primary25: 'chocolate',
                primary: 'brown',
              },
            })}
          />
        </div>

        <div className="filter-select filter-select-small">
          <div className="filter-header">Years</div>
          <Select
            isMulti
            name="years"
            options={[{value: 'all', label: 'Select All'}, ...years.map(year => ({
              value: year,
              label: year.toString()
            }))]}
            value={pendingYears.includes('all') ? [{
              value: 'all',
              label: 'Select All'
            }, ...years.map(year => ({value: year, label: year.toString()}))] : pendingYears.map(year => ({
              value: year,
              label: year.toString()
            }))}
            className="basic-multi-select"
            classNamePrefix="select"
            onChange={handleYearChange}
          />
        </div>
        <div className="filter-button">
          <button onClick={handleApply}>Apply</button>
        </div>
      </div>
    </div>
  );
};

export default FilterComponent;
