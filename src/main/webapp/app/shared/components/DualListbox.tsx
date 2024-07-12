import React, { useEffect, useState } from 'react';
import { Button, ButtonGroup, Col, Label, Row } from 'reactstrap';
import { ListboxItem } from '../util/ListboxItem';
import { faChevronLeft, faChevronRight, faAnglesLeft, faAnglesRight } from '@fortawesome/free-solid-svg-icons';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { Translate } from 'react-jhipster';

interface DualListboxProps {
  items: ListboxItem[];               // All possible items
  selectedItems: ListboxItem[];       // Selected items
  label: string;
  name: string;
  id: string;
  onSelectionChange?: (selectedItems: ListboxItem[]) => void;  // Callback to expose selected items
  showMoveAllButtons?: boolean;
}

const DualListbox: React.FC<DualListboxProps> = ({ items, selectedItems: initialSelectedItems, label, name, id, onSelectionChange, showMoveAllButtons = false }) => {
  const [availableItems, setAvailableItems] = useState<ListboxItem[]>(items.filter(item => !initialSelectedItems.find(si => si.id === item.id)));
  const [selectedItems, setSelectedItems] = useState<ListboxItem[]>(items.filter(item => initialSelectedItems.find(si => si.id === item.id)));

  const [selectedAvailable, setSelectedAvailable] = useState<ListboxItem[]>([]);
  const [selectedSelected, setSelectedSelected] = useState<ListboxItem[]>([]);

  useEffect(() => {
    cleanSelections();
    const aItems = items.filter(item => !initialSelectedItems.find(si => si.id === item.id));
    const sItems = items.filter(item => initialSelectedItems.find(si => si.id === item.id));
    setSelectedItems(sItems);
    setAvailableItems(aItems);
  }, [initialSelectedItems]);

  // Updates the status and notifies the consumer of the component when the selection changes
  const updateSelections = (newSelectedItems: ListboxItem[], newAvailableItems: ListboxItem[]) => {
    setSelectedItems(newSelectedItems);
    setAvailableItems(newAvailableItems);
    if (onSelectionChange) {
      onSelectionChange(newSelectedItems);
    }
  };


  const handleSelectAvailable = (event: React.ChangeEvent<HTMLSelectElement>) => {
    const selected = Array.from(event.target.selectedOptions, option => availableItems.find(item => item.id.toString() === option.value)!);
    setSelectedAvailable(selected);
  };

  const handleSelectSelected = (event: React.ChangeEvent<HTMLSelectElement>) => {
    const selected = Array.from(event.target.selectedOptions, option => selectedItems.find(item => item.id.toString() === option.value)!);
    setSelectedSelected(selected);
  };

  const cleanSelections = () => {
    setSelectedAvailable([]);
    setSelectedSelected([]);
  }

  const moveSelected = (fromSelected: boolean) => {
    if (fromSelected) {
      const newAvailableItems = [...availableItems, ...selectedSelected];
      const newSelectedItems = selectedItems.filter(item => !selectedSelected.includes(item));
      updateSelections(newSelectedItems, newAvailableItems);
    } else {
      const newSelectedItems = [...selectedItems, ...selectedAvailable];
      const newAvailableItems = availableItems.filter(item => !selectedAvailable.includes(item));
      updateSelections(newSelectedItems, newAvailableItems);
    }
    cleanSelections();
  };

  const moveAll = (fromSelected: boolean) => {
    if (fromSelected) {
      const newAvailableItems = [...availableItems, ...selectedItems];
      updateSelections([], newAvailableItems);
    } else {
      const newSelectedItems = [...selectedItems, ...availableItems];
      updateSelections(newSelectedItems, []);
    }
    cleanSelections();
  };


  return (
    <div className="mb-5rem">
      <Label for={id} id={`${id}Label`} className="form-label f-weight-500">{label}</Label>

      <div className="d-flex justify-content-center align-items-center">
        <Row>
          <Col className='dual-listbox-column'>
            <label> <Translate contentKey='global.dualListBox.available' /> </label>
            <select multiple value={selectedAvailable.map(item => item.id.toString())}
              onChange={handleSelectAvailable} id={id+'_0'} name={name+'_0'}
              className='form-control dual-listbox-select'>
              {availableItems.map(item => (
                <option key={item.id} value={item.id}>{item.name}</option>
              ))}
            </select>
          </Col>

          <Col className='dual-listbox-column'>
            <ButtonGroup vertical className='align-center-vertical mg-t-25'>
              <Button outline onClick={() => moveSelected(false)} color='success' className='btn-outline-success-listbox'>
                <Translate contentKey='global.dualListBox.addSelected' /> &nbsp;
                <FontAwesomeIcon icon={faChevronRight} />
              </Button>

              {
                showMoveAllButtons &&
                  <Button outline onClick={() => moveAll(false)} color='success' className='btn-outline-success-listbox'>
                  <Translate contentKey='global.dualListBox.addAll' /> &nbsp;
                  <FontAwesomeIcon icon={faAnglesRight} />
                </Button>
              }

              <Button outline onClick={() => moveSelected(true)} color='danger' className='btn-outline-danger-listbox'>
                <FontAwesomeIcon icon={faChevronLeft} /> &nbsp;
                <Translate contentKey='global.dualListBox.removeSelected' />
              </Button>

              {
                showMoveAllButtons &&
                  <Button outline onClick={() => moveAll(true)} color='danger' className='btn-outline-danger-listbox'>
                    <FontAwesomeIcon icon={faAnglesLeft} /> &nbsp;
                    <Translate contentKey='global.dualListBox.removeAll' />
                  </Button>
              }
            </ButtonGroup>
          </Col>

          <Col className='dual-listbox-column'>
            <label><Translate contentKey='global.dualListBox.selected' /></label>
            <select multiple value={selectedSelected.map(item => item.id.toString())}
              onChange={handleSelectSelected} id={id} name={name}
              className='form-control dual-listbox-select'>
              {selectedItems.map(item => (
                <option key={item.id} value={item.id}>{item.name}</option>
              ))}
            </select>
          </Col>
        </Row>

      </div>
    </div>

  );
}

export default DualListbox;
