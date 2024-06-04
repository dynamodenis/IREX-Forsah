package org.irex.forsah.service;

import java.util.ArrayList;
import java.util.List;

import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.repository.projections.ScoringMatrixRepliesInstiProjection;
import org.irex.forsah.repository.projections.ScoringMatrixRowProjection;
import org.irex.forsah.service.dto.tables_visualizations.ResponseByInstitutionDTO;
import org.irex.forsah.service.dto.tables_visualizations.ScoringMatrixDTO;
import org.irex.forsah.service.dto.tables_visualizations.ScoringMatrixRowDTO;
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

    public ScoringMatrixDTO findScoringMatrix(List<Integer> pInstitutions, List<Integer> pYears) {
        ScoringMatrixDTO scoringMatrix = new ScoringMatrixDTO();
        List<ScoringMatrixRowProjection> result = replyDetailsRepository.findScoringMatrixRows();
        List<String> xPaths = new ArrayList<String>() {{
            add("fup_section_1/fup_section_1_1/fup_section_1_1_1");
            add("fup_section_1/fup_section_1_1/fup_section_1_1_2");
            add("fup_section_1/fup_section_1_1/fup_section_1_1_3");
            add("fup_section_1/fup_section_1_2/fup_section_1_2_2");
        }};
        List<Integer> surveyIds = new ArrayList<Integer>() {{
            add(1003);
        }};
        List<ScoringMatrixRepliesInstiProjection> replies = replyDetailsRepository.findScoringMatrixRepliesByInstitutionsHardcoded(pInstitutions, pYears);
        // List<ScoringMatrixRepliesInstiProjection> replies = replyDetailsRepository.findScoringMatrixRepliesByInstitutions(pInstitutions, pYears, xPaths, surveyIds);

        List<ScoringMatrixRowDTO> scoringMatrixRows = new ArrayList<ScoringMatrixRowDTO>();
        for (ScoringMatrixRowProjection scoringMatrixProjection : result) {
            ScoringMatrixRowDTO scoringMatrixDTO = new ScoringMatrixRowDTO(scoringMatrixProjection.getSection(),
                    scoringMatrixProjection.getSubSection(), 
                    scoringMatrixProjection.getCriteria(),
                    scoringMatrixProjection.getObjective());

            for (ScoringMatrixRepliesInstiProjection reply : replies) {
                if (reply.getXPathSource().equals(scoringMatrixProjection.getKoboXPath())) {
                    ResponseByInstitutionDTO responseByInstitutionDTO = new ResponseByInstitutionDTO(reply.getInstitutionId(),
                            reply.getInstitutionName(), 
                            reply.getScore(), 
                            reply.getCapacityBuilding(), 
                            reply.getFacilitatorComments());
                    scoringMatrixDTO.getResponses().add(responseByInstitutionDTO);

                    scoringMatrix.addInstitution(reply.getInstitutionId(), reply.getInstitutionName());
                }
            }
            scoringMatrixRows.add(scoringMatrixDTO);
        }

        scoringMatrix.setRows(scoringMatrixRows);

        return scoringMatrix;
    }

    

}
