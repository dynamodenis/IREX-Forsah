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

    public ScoringMatrixDTO findScoringMatrix() {
        List<Integer> institutions = new ArrayList<Integer>();
        List<Integer> years = new ArrayList<Integer>();
        ScoringMatrixDTO scoringMatrix = new ScoringMatrixDTO();
        List<ScoringMatrixRowProjection> result = replyDetailsRepository.findScoringMatrixRows(institutions, years );
        List<ScoringMatrixRepliesInstiProjection> replies = replyDetailsRepository.findScoringMatrixRepliesByInstitutions(institutions, years);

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
