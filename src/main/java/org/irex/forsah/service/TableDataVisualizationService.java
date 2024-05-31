package org.irex.forsah.service;

import java.util.ArrayList;
import java.util.List;

import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.repository.projections.ScoringMatrixProjection;
import org.irex.forsah.service.dto.ScoringMatrixDTO;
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

    public List<ScoringMatrixDTO> findScoringMatrix() {
        List<Integer> institutions = new ArrayList<Integer>();
        List<Integer> years = new ArrayList<Integer>();
        List<ScoringMatrixProjection> result = replyDetailsRepository.findScoringMatrix(institutions, years );

        List<ScoringMatrixDTO> scoringMatrixDTOs = new ArrayList<ScoringMatrixDTO>();
        for (ScoringMatrixProjection scoringMatrixProjection : result) {
            ScoringMatrixDTO scoringMatrixDTO = new ScoringMatrixDTO(scoringMatrixProjection.getSection(),
                    scoringMatrixProjection.getSubSection(), 
                    scoringMatrixProjection.getCriteria(),
                    scoringMatrixProjection.getObjective());
            scoringMatrixDTOs.add(scoringMatrixDTO);
        }

        return scoringMatrixDTOs;
    }

    

}
