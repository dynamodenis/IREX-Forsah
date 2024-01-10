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

describe('QuestionReplyType e2e test', () => {
  const questionReplyTypePageUrl = '/question-reply-type';
  const questionReplyTypePageUrlPattern = new RegExp('/question-reply-type(\\?.*)?$');
  const username = Cypress.env('E2E_USERNAME') ?? 'user';
  const password = Cypress.env('E2E_PASSWORD') ?? 'user';
  const questionReplyTypeSample = { name: 'worn institutionalize' };

  let questionReplyType;

  beforeEach(() => {
    cy.login(username, password);
  });

  beforeEach(() => {
    cy.intercept('GET', '/api/question-reply-types+(?*|)').as('entitiesRequest');
    cy.intercept('POST', '/api/question-reply-types').as('postEntityRequest');
    cy.intercept('DELETE', '/api/question-reply-types/*').as('deleteEntityRequest');
  });

  afterEach(() => {
    if (questionReplyType) {
      cy.authenticatedRequest({
        method: 'DELETE',
        url: `/api/question-reply-types/${questionReplyType.id}`,
      }).then(() => {
        questionReplyType = undefined;
      });
    }
  });

  it('QuestionReplyTypes menu should load QuestionReplyTypes page', () => {
    cy.visit('/');
    cy.clickOnEntityMenuItem('question-reply-type');
    cy.wait('@entitiesRequest').then(({ response }) => {
      if (response.body.length === 0) {
        cy.get(entityTableSelector).should('not.exist');
      } else {
        cy.get(entityTableSelector).should('exist');
      }
    });
    cy.getEntityHeading('QuestionReplyType').should('exist');
    cy.url().should('match', questionReplyTypePageUrlPattern);
  });

  describe('QuestionReplyType page', () => {
    describe('create button click', () => {
      beforeEach(() => {
        cy.visit(questionReplyTypePageUrl);
        cy.wait('@entitiesRequest');
      });

      it('should load create QuestionReplyType page', () => {
        cy.get(entityCreateButtonSelector).click();
        cy.url().should('match', new RegExp('/question-reply-type/new$'));
        cy.getEntityCreateUpdateHeading('QuestionReplyType');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionReplyTypePageUrlPattern);
      });
    });

    describe('with existing value', () => {
      beforeEach(() => {
        cy.authenticatedRequest({
          method: 'POST',
          url: '/api/question-reply-types',
          body: questionReplyTypeSample,
        }).then(({ body }) => {
          questionReplyType = body;

          cy.intercept(
            {
              method: 'GET',
              url: '/api/question-reply-types+(?*|)',
              times: 1,
            },
            {
              statusCode: 200,
              body: [questionReplyType],
            },
          ).as('entitiesRequestInternal');
        });

        cy.visit(questionReplyTypePageUrl);

        cy.wait('@entitiesRequestInternal');
      });

      it('detail button click should load details QuestionReplyType page', () => {
        cy.get(entityDetailsButtonSelector).first().click();
        cy.getEntityDetailsHeading('questionReplyType');
        cy.get(entityDetailsBackButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionReplyTypePageUrlPattern);
      });

      it('edit button click should load edit QuestionReplyType page and go back', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('QuestionReplyType');
        cy.get(entityCreateSaveButtonSelector).should('exist');
        cy.get(entityCreateCancelButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionReplyTypePageUrlPattern);
      });

      it('edit button click should load edit QuestionReplyType page and save', () => {
        cy.get(entityEditButtonSelector).first().click();
        cy.getEntityCreateUpdateHeading('QuestionReplyType');
        cy.get(entityCreateSaveButtonSelector).click();
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionReplyTypePageUrlPattern);
      });

      it('last delete button click should delete instance of QuestionReplyType', () => {
        cy.intercept('GET', '/api/question-reply-types/*').as('dialogDeleteRequest');
        cy.get(entityDeleteButtonSelector).last().click();
        cy.wait('@dialogDeleteRequest');
        cy.getEntityDeleteDialogHeading('questionReplyType').should('exist');
        cy.get(entityConfirmDeleteButtonSelector).click();
        cy.wait('@deleteEntityRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(204);
        });
        cy.wait('@entitiesRequest').then(({ response }) => {
          expect(response.statusCode).to.equal(200);
        });
        cy.url().should('match', questionReplyTypePageUrlPattern);

        questionReplyType = undefined;
      });
    });
  });

  describe('new QuestionReplyType page', () => {
    beforeEach(() => {
      cy.visit(`${questionReplyTypePageUrl}`);
      cy.get(entityCreateButtonSelector).click();
      cy.getEntityCreateUpdateHeading('QuestionReplyType');
    });

    it('should create an instance of QuestionReplyType', () => {
      cy.get(`[data-cy="name"]`).type('solidly');
      cy.get(`[data-cy="name"]`).should('have.value', 'solidly');

      cy.get(`[data-cy="description"]`).type('antique before wifi');
      cy.get(`[data-cy="description"]`).should('have.value', 'antique before wifi');

      cy.get(entityCreateSaveButtonSelector).click();

      cy.wait('@postEntityRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(201);
        questionReplyType = response.body;
      });
      cy.wait('@entitiesRequest').then(({ response }) => {
        expect(response.statusCode).to.equal(200);
      });
      cy.url().should('match', questionReplyTypePageUrlPattern);
    });
  });
});
