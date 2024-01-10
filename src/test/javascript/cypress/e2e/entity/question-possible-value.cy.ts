import {
  entityTableSelector,
  entityDetailsButtonSelector,
  entityDetailsBackButtonSelector,
  entityCreateButtonSelector,
  entityCreateSaveButtonSelector,
  entityCreateCancelButtonSelector,
  entityEditButtonSelector,
  entityDeleteButtonSelector,
  entityConfirmDeleteButtonSelector,
} from '../../support/entity';

describe('QuestionPossibleValue e2e test', () => {
  const questionPossibleValuePageUrl = '/question-possible-value';
  const questionPossibleValuePageUrlPattern = new RegExp('/question-possible-value(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const questionPossibleValueSample = { value: 'more afore squash' };

  let questionPossibleValue;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/question-possible-values+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/question-possible-values').as('postEntityRequest');
    cy.intercept('DELETE', '/api/question-possible-values/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (questionPossibleValue) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/question-possible-values/${questionPossibleValue.id}`,
      }).then(() => {
        questionPossibleValue = undefined;
      });
    }
  });

  it('QuestionPossibleValues menu should load QuestionPossibleValues page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('question-possible-value');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('QuestionPossibleValue').should('exist');
    cy.url().should('match', questionPossibleValuePageUrlPattern);
  });

  describe('QuestionPossibleValue page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(questionPossibleValuePageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create QuestionPossibleValue page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/question-possible-value/new$'));
        cy.getEntityCreateUpdateHeading('QuestionPossibleValue');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionPossibleValuePageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/question-possible-values',
          body: questionPossibleValueSample,
        }).then(({ body }) => {
          questionPossibleValue = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/question-possible-values+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [questionPossibleValue],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(questionPossibleValuePageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details QuestionPossibleValue page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('questionPossibleValue');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionPossibleValuePageUrlPattern);
      });

      it('edit button click should load edit QuestionPossibleValue page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('QuestionPossibleValue');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionPossibleValuePageUrlPattern);
      });

      it('edit button click should load edit QuestionPossibleValue page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('QuestionPossibleValue');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionPossibleValuePageUrlPattern);
      });

      it('last delete button click should delete instance of QuestionPossibleValue', () => {
        cy.intercept('GET', '/api/question-possible-values/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('questionPossibleValue').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionPossibleValuePageUrlPattern);

        questionPossibleValue = undefined;
      });
    });
  });

  describe('new QuestionPossibleValue page', () => {
    beforeEach(() => {
      cy.visit(`${questionPossibleValuePageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('QuestionPossibleValue');
    });

    it('should create an instance of QuestionPossibleValue', () => {
      cy.get(`[data-cy="value"]`).type('inside');
      cy.get(`[data-cy="value"]`).should('have.value', 'inside');

      cy.get(`[data-cy="order"]`).type('23140');
      cy.get(`[data-cy="order"]`).should('have.value', '23140');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        questionPossibleValue = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', questionPossibleValuePageUrlPattern);
    });
  });
});
