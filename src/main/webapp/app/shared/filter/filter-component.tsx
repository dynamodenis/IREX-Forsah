import React, { useEffect, useState } from 'react';
import { IInstitution } from 'app/shared/model/institution.model';
import Select from 'react-select';
import {getFilter} from './filter-component-reducer';
import './filter.css';
import {useAppDispatch, useAppSelector} from "app/config/store";

interface FilterComponentProps {
  onFilterChange: (filter: { selectedInstitutions: Number[]; selectedYears: number[] }) => void;
}

const FilterComponent: React.FC<FilterComponentProps> = ({ onFilterChange }) => {
  const dispatch = useAppDispatch();
  const loginName = useAppSelector((state) => state.authentication.account.login);
  const filterState = useAppSelector((state) => state.filterSlice);
  const { institutions = [], years = [] } = filterState || {};

  const [selectedInstitutions, setSelectedInstitutions] = useState<number[]>([]);
  const [selectedYears, setSelectedYears] = useState<number[]>([]);
  const [pendingInstitutions, setPendingInstitutions] = useState<number[]>();
  const [pendingYears, setPendingYears] = useState<number[]>(years[0] ? [years[0]] : []);

  useEffect(() => {
    dispatch(getFilter(loginName));
  }, [dispatch]);

  useEffect(() => {
    onFilterChange({ selectedInstitutions: selectedInstitutions, selectedYears: selectedYears });
  }, [selectedInstitutions, selectedYears, onFilterChange]);

  const handleInstitutionChange = (selectedOptions: any) => {
    setPendingInstitutions(selectedOptions.map((option: any) => option.value.id));
  };

  const handleYearChange = (selectedOptions: any) => {
    setPendingYears(selectedOptions.map((option: any) => option.value));
  };

  const handleApply = () => {
    setSelectedInstitutions(pendingInstitutions);
    setSelectedYears(pendingYears);
  };
  return (
    <div>
      <div className="filter-header">Filters</div>
      <div className="filter-container">
        <div className="filter-select">
          <div className="filter-header">Institutions</div>
          <Select
            isMulti
            name="institutions"
            options={institutions.map(institution => ({value: institution, label: institution.name}))}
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
            options={years.map(year => ({value: year, label: year.toString()}))}
            className="basic-multi-select"
            classNamePrefix="select"
            onChange={handleYearChange}
          />
        </div>
        <div>
          <button onClick={handleApply}>Apply</button>
        </div>
      </div>
    </div>
  );
};

export default FilterComponent;
