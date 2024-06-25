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

describe('QuestionOption e2e test', () => {
  const questionOptionPageUrl = '/question-option';
  const questionOptionPageUrlPattern = new RegExp('/question-option(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const questionOptionSample = { name: 'lighting', value: 'yowza uh-huh yet' };

  let questionOption;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/question-options+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/question-options').as('postEntityRequest');
    cy.intercept('DELETE', '/api/question-options/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (questionOption) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/question-options/${questionOption.id}`,
      }).then(() => {
        questionOption = undefined;
      });
    }
  });

  it('QuestionOptions menu should load QuestionOptions page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('question-option');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('QuestionOption').should('exist');
    cy.url().should('match', questionOptionPageUrlPattern);
  });

  describe('QuestionOption page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(questionOptionPageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create QuestionOption page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/question-option/new$'));
        cy.getEntityCreateUpdateHeading('QuestionOption');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionOptionPageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/question-options',
          body: questionOptionSample,
        }).then(({ body }) => {
          questionOption = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/question-options+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [questionOption],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(questionOptionPageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details QuestionOption page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('questionOption');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionOptionPageUrlPattern);
      });

      it('edit button click should load edit QuestionOption page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('QuestionOption');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionOptionPageUrlPattern);
      });

      it('edit button click should load edit QuestionOption page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('QuestionOption');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionOptionPageUrlPattern);
      });

      it('last delete button click should delete instance of QuestionOption', () => {
        cy.intercept('GET', '/api/question-options/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('questionOption').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionOptionPageUrlPattern);

        questionOption = undefined;
      });
    });
  });

  describe('new QuestionOption page', () => {
    beforeEach(() => {
      cy.visit(`${questionOptionPageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('QuestionOption');
    });

    it('should create an instance of QuestionOption', () => {
      cy.get(`[data-cy="name"]`).type('strong');
      cy.get(`[data-cy="name"]`).should('have.value', 'strong');

      cy.get(`[data-cy="value"]`).type('past recreation incidentally');
      cy.get(`[data-cy="value"]`).should('have.value', 'past recreation incidentally');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        questionOption = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', questionOptionPageUrlPattern);
    });
  });
});
