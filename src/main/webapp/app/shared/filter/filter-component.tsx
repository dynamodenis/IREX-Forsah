import React, { useEffect, useState } from 'react';
import { IInstitution } from 'app/shared/model/institution.model';
import axios from 'axios';
import Select from 'react-select';

interface FilterComponentProps {
  onFilterChange: (filter: { institution: IInstitution[]; years: number[] }) => void;
}

const FilterComponent: React.FC<FilterComponentProps> = ({ onFilterChange }) => {
  const [institutions, setInstitutions] = useState<IInstitution[]>([]);
  const [years, setYears] = useState<number[]>([]);
  const [selectedInstitutions, setSelectedInstitutions] = useState<IInstitution[]>([]);
  const [selectedYears, setSelectedYears] = useState<number[]>([]);

  useEffect(() => {
    axios.get<IInstitution[]>('api/institutions').then(response => setInstitutions(response.data));
    axios.get<number[]>('api/years').then(response => setYears(response.data));
  }, []);

  useEffect(() => {
    onFilterChange({ institution: selectedInstitutions, years: selectedYears });
  }, [selectedInstitutions, selectedYears, onFilterChange]);

  const handleInstitutionChange = (selectedOptions: any) => {
    setSelectedInstitutions(selectedOptions.map((option: any) => option.value));
  };

  const handleYearChange = (selectedOptions: any) => {
    setSelectedYears(selectedOptions.map((option: any) => option.value));
  };

  return (
    <div>
      <Select
        isMulti
        name="institutions"
        options={institutions.map(institution => ({ value: institution, label: institution.name }))}
        className="basic-multi-select"
        classNamePrefix="select"
        onChange={handleInstitutionChange}
      />
      <Select
        isMulti
        name="years"
        options={years.map(year => ({ value: year, label: year.toString() }))}
        className="basic-multi-select"
        classNamePrefix="select"
        onChange={handleYearChange}
      />
    </div>
  );
};

export default FilterComponent;
