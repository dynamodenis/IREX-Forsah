export interface ValidationRule {
    value: any;
    message: string;
}
  
export interface ValidationConfig {
    minLength?: ValidationRule;
    maxLength?: ValidationRule;
    pattern?: ValidationRule;
    emailPattern?: { message: string };
    min?: ValidationRule;
    max?: ValidationRule;
    fixLength?: ValidationRule;
}
  
export function validateField(id: string, value: string, validationConfig: ValidationConfig) {
    const element = document.getElementById(id) as HTMLInputElement | null;
    if (!element) return true;
  
    let isValid = true;
    let errorMessages: string[] = [];
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    const isEmpty = value.length === 0;
  
    Object.entries(validationConfig).forEach(([ruleKey, rule]) => {
      if (!rule) return;

      if (isEmpty && !['min', 'max'].includes(ruleKey)) {
        return;
      }
      
      switch (ruleKey) {
        case 'fixLength':
          if (value.length != rule.value) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
        case 'minLength':
          if (value.length < rule.value) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
        case 'maxLength':
          if (value.length > rule.value) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
        case 'pattern':
          if (!rule.value.test(value)) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
        case 'emailPattern':
          if (!emailRegex.test(value)) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
        case 'min':
          if (parseFloat(value) < rule.value) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
        case 'max':
          if (parseFloat(value) > rule.value) {
            errorMessages.push(rule.message);
            isValid = false;
          }
          break;
      }
    });
  
    updateDOMWithValidationResult(element, isValid, errorMessages, isEmpty);
    return isValid;
}


function updateDOMWithValidationResult(element: HTMLInputElement, isValid: boolean, errorMessages: string[], isEmpty: boolean) {
    const parentElement = element.parentElement;
  
    // Removes any existing error messages
    const existingFeedback = parentElement?.querySelector('.invalid-feedback');
    if (existingFeedback) {
      parentElement.removeChild(existingFeedback);
    }
  
    // Only change the class if the field is not empty or it's part of min/max validation
    if (!isEmpty || !isValid) {
      element.className = isValid ? 'form-control is-valid' : 'form-control is-invalid';
    } else {
      element.classList.remove('is-valid', 'is-invalid');
    }
  
    // If it is invalid, adds the error message
    if (!isValid) {
      const errorDiv = document.createElement('div');
      errorDiv.className = 'invalid-feedback';
      errorDiv.textContent = errorMessages.join(' '); // Assumes that there may be more than one error message.
      errorDiv.style.display = 'block';
  
      if (parentElement) {
        element.insertAdjacentElement('afterend', errorDiv);
      }
    }
  }

  
  