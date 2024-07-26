package org.irex.forsah.service;

import java.util.ArrayList;
import java.util.List;

import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.repository.projections.ScoringMatrixRepliesInstiProjection;
import org.irex.forsah.repository.projections.ScoringMatrixRowProjection;
import org.irex.forsah.repository.projections.TableBandingCriteriaProjection;
import org.irex.forsah.repository.projections.TableReviewTemplateProjection;
import org.irex.forsah.service.dto.tables_visualizations.ScoringMatrixDTO;
import org.irex.forsah.service.dto.tables_visualizations.ScoringMatrixRowDTO;
import org.irex.forsah.service.dto.tables_visualizations.TableBandingCriteriaDTO;
import org.irex.forsah.service.dto.tables_visualizations.TableReviewTemplateDTO;
import org.springframework.stereotype.Service;

/**
 * Service consultant for the data submitted by the users to be visualized in tables.
 * 
 */
@Service
public class TableDataVisualizationService {

    private final ReplyDetailsRepository replyDetailsRepository;    

    public TableDataVisualizationService(ReplyDetailsRepository replyDetailsRepository) {
        this.replyDetailsRepository = replyDetailsRepository;
    }

    //public ReplyService() {}

    public List<ScoringMatrixDTO> findScoringMatrix(List<Integer> pInstitutionIds, List<Integer> pYears) {
        List<ScoringMatrixDTO> scoringMatrixList = new ArrayList<ScoringMatrixDTO>();

        ScoringMatrixDTO scoringMatrix;
        List<ScoringMatrixRowProjection> result = replyDetailsRepository.findScoringMatrixRows();
        List<String> xPaths = new ArrayList<String>();
        List<Long> surveyIds = new ArrayList<Long>();

        getSurveysAndXPaths(result, surveyIds, xPaths);

        String xPathSources = "{" + String.join(",", xPaths) + "}";

        for (Integer institutionId : pInstitutionIds) {
            scoringMatrix = new ScoringMatrixDTO();
            List<ScoringMatrixRepliesInstiProjection> repliesByInstitution = replyDetailsRepository.findScoringMatrixRepliesByInstitutions(institutionId, pYears, xPathSources, surveyIds);

            if (!repliesByInstitution.isEmpty()) {
                // #region Institution data
                String institutionName = repliesByInstitution.get(0).getInstitutionName();
                scoringMatrix.addInstitution(institutionId.longValue(), institutionName);
                // #endregion
                
                List<ScoringMatrixRowDTO> scoringMatrixRows = new ArrayList<ScoringMatrixRowDTO>();
                for (ScoringMatrixRowProjection scoringMatrixProjection : result) {
                    ScoringMatrixRowDTO scoringMatrixDTO = new ScoringMatrixRowDTO(scoringMatrixProjection.getSection(),
                            scoringMatrixProjection.getSubSection(), 
                            scoringMatrixProjection.getCriteria(),
                            scoringMatrixProjection.getObjective());

                    for (ScoringMatrixRepliesInstiProjection reply : repliesByInstitution) {
                        if (reply.getXPathSource().equals(scoringMatrixProjection.getKoboXPath())) {
                            scoringMatrixDTO.setScore(reply.getScore());
                            scoringMatrixDTO.setCapacityBuilding(reply.getCapacityBuilding());
                            scoringMatrixDTO.setFacilitatorComments(reply.getFacilitatorComments());
                        }
                    }
                    scoringMatrixRows.add(scoringMatrixDTO);
                }

                scoringMatrix.setRows(scoringMatrixRows);
                scoringMatrixList.add(scoringMatrix);
            }
        }
        return scoringMatrixList;
    }

    private void getSurveysAndXPaths(List<ScoringMatrixRowProjection> pScoringMatrixProjList, List<Long> surveyIds, List<String> xPaths) {
        for (ScoringMatrixRowProjection scoringMatrixProjection : pScoringMatrixProjList) {
            if (!surveyIds.contains(scoringMatrixProjection.getSurveyId())) {
                surveyIds.add(scoringMatrixProjection.getSurveyId());
            }
            if (!xPaths.contains(scoringMatrixProjection.getKoboXPath())) {
                xPaths.add(scoringMatrixProjection.getKoboXPath());
            }
        }
    
    }

    public List<TableReviewTemplateDTO> findReviewTable() {
        List<TableReviewTemplateDTO> result = new ArrayList<TableReviewTemplateDTO>();
        List<TableReviewTemplateProjection> tableReviewTemplateProjections = replyDetailsRepository.findReviewTemplateTableRows();

        for (TableReviewTemplateProjection tableReviewTemplateProjection : tableReviewTemplateProjections) {
            TableReviewTemplateDTO tableReviewTemplateDTO = new TableReviewTemplateDTO(tableReviewTemplateProjection.getSection(),
                    tableReviewTemplateProjection.getSubSection(), 
                    tableReviewTemplateProjection.getCriteria(),
                    tableReviewTemplateProjection.getRecommendedEvidence(),
                    tableReviewTemplateProjection.getQuantifiableData(),
                    tableReviewTemplateProjection.getRecommendedStakeholders(),
                    tableReviewTemplateProjection.getRecommendedDocumentation());
            result.add(tableReviewTemplateDTO);
        }

        return result;
    }

    public List<TableBandingCriteriaDTO> findBandingCriteria() {
        List<TableBandingCriteriaDTO> result = new ArrayList<TableBandingCriteriaDTO>();
        List<TableBandingCriteriaProjection> tableBandingCriteriaProjections = replyDetailsRepository.findBandingCriteriaTableRows();

        for (TableBandingCriteriaProjection tableBandingCriteriaProjection : tableBandingCriteriaProjections) {
            TableBandingCriteriaDTO tableBandingCriteriaDTO = new TableBandingCriteriaDTO(tableBandingCriteriaProjection.getSection(),
                    tableBandingCriteriaProjection.getSubSection(), 
                    tableBandingCriteriaProjection.getCriteria(),
                    tableBandingCriteriaProjection.getFledgling(),
                    tableBandingCriteriaProjection.getEmerging(),
                    tableBandingCriteriaProjection.getConsolidating(),
                    tableBandingCriteriaProjection.getSustaining());
            result.add(tableBandingCriteriaDTO);
        }

        return result;
    }
    

}
