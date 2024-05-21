import React, { useEffect, useState } from 'react';
import { IInstitution } from 'app/shared/model/institution.model';
import { IFilter } from 'app/shared/model/forsah-filter.model';
import {Translate, translate} from 'react-jhipster';
import axios from 'axios';
import { FormGroup, Label, Input } from 'reactstrap';

interface FilterComponentProps {
  onFilterChange: (filter: { institution: IInstitution[]; years: number[] }) => void;
}

const FilterComponent: React.FC<FilterComponentProps> = ({ onFilterChange }) => {
  const [institutions, setInstitutions] = useState<IInstitution[]>([]);
  const [years, setYears] = useState<number[]>([]);
  const [selectedInstitutions, setSelectedInstitutions] = useState<IInstitution[]>([]);
  const [selectedYears, setSelectedYears] = useState<number[]>([]);

  useEffect(() => {
    // Fetch institutions and years from the server
    // Replace the URLs with your actual endpoints
    axios.get<IInstitution[]>('api/institutions').then(response => setInstitutions(response.data));
    axios.get<number[]>('api/years').then(response => setYears(response.data));
  }, []);

  useEffect(() => {
    onFilterChange({ institution: selectedInstitutions, years: selectedYears });
  }, [selectedInstitutions, selectedYears, onFilterChange]);

const handleInstitutionChange = (event: React.ChangeEvent<HTMLInputElement>) => {
  const selectedOptions = Array.from((event.target as unknown as HTMLSelectElement).selectedOptions, option => option.value);
  setSelectedInstitutions(institutions.filter(inst => selectedOptions.includes(inst.id.toString())));
};

const handleYearChange = (event: React.ChangeEvent<HTMLInputElement>) => {
  const selectedOptions = Array.from((event.target as unknown as HTMLSelectElement).selectedOptions, option => option.value);
  setSelectedYears(years.filter(year => selectedOptions.includes(year.toString())));
};

  return (
    <div>
      <FormGroup>
        <Label for="institution-select">Institutions</Label>
        <Input type="select" name="selectMulti" id="institution-select" multiple onChange={handleInstitutionChange}>
          {institutions.map((institution) => (
            <option key={institution.id} value={institution.id}>{institution.name}</option>
          ))}
        </Input>
      </FormGroup>
      <FormGroup>
        <Label for="year-select">Years</Label>
        <Input type="select" name="selectMulti" id="year-select" multiple onChange={handleYearChange}>
          {years.map((year) => (
            <option key={year} value={year}>{year}</option>
          ))}
        </Input>
      </FormGroup>
    </div>
  );
};

export default FilterComponent;
