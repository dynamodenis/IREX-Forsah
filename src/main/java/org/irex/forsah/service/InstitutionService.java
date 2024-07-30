package org.irex.forsah.service;

import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.repository.projections.InstitutionItemListProjection;
import org.irex.forsah.repository.projections.InstitutionProjection;
import org.irex.forsah.repository.projections.SurveyToDoBasicProjection;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.dto.InstitutionDeleteableResponseDTO;
import org.irex.forsah.service.dto.InstitutionHasAllSectionsApprovedDTO;
import org.irex.forsah.service.dto.InstitutionItemListDTO;
import org.irex.forsah.service.dto.InstitutionMiniDTO;
import org.irex.forsah.service.dto.SurveyInstitutionDTO;
import org.irex.forsah.service.dto.UserInstitutionDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import jakarta.transaction.Transactional;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.Set;



/**
 * Service for Surveys operations (and versions of surveys).
 */
@Service
public class InstitutionService {

    private final Logger log = LoggerFactory.getLogger(InstitutionService.class);

    private final InstitutionRepository institutionRepository;
    private final UserService userService;
    private final SurveyService surveyService;
    private final SurveyToDoRepository surveyToDoRepository;
    private final ReplyService replyService;

    public InstitutionService(InstitutionRepository institutionRepository,
                              UserService userService,
                              SurveyService surveyService,
                              SurveyToDoRepository surveyToDoRepository,
                              ReplyService replyService) {
        this.institutionRepository = institutionRepository;
        this.userService = userService;
        this.surveyService = surveyService;
        this.surveyToDoRepository = surveyToDoRepository;
        this.replyService = replyService;
    }

    public List<InstitutionMiniDTO> getInstitutionsByUserRol(final String pUserName) {
        List<InstitutionMiniDTO> result = new ArrayList<InstitutionMiniDTO>();
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(pUserName);
        boolean isAdmin = false;
        boolean isTvetAdmin = false;
        boolean isIrexAdmin = false;

        if (userOptional.isPresent()) {
            User user = userOptional.orElseThrow(() -> new RuntimeException("User not found"));

            Set<Authority> authorities = user.getAuthorities();
            for (Authority authority : authorities) {
                if (authority.getName().equals(AuthoritiesConstants.ADMIN)) {
                    isAdmin = true;
                } else if (authority.getName().equals(AuthoritiesConstants.TVET_ADMIN)) {
                    isTvetAdmin = true;
                } else if (authority.getName().equals(AuthoritiesConstants.IREX_ADMIN)) {
                    isIrexAdmin = true;
                }
            }

            List<InstitutionProjection> projections = new ArrayList<InstitutionProjection>();
            if (isAdmin || isIrexAdmin) {
                projections = institutionRepository.findAllDTO();
            } else if (isTvetAdmin) {
                projections = institutionRepository.findAllByUser(user.getId());
            }

            for (InstitutionProjection projection : projections) {
                InstitutionMiniDTO dto = new InstitutionMiniDTO(projection.getId(), projection.getName(), projection.getAcronym());
                result.add(dto);
            }
        }

        return result;
    }

    public List<Institution> getInstitutionsByUser(final String pUserName) {
        List<Institution> result = new ArrayList<Institution>();
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(pUserName);

        if (userOptional.isPresent()) {
            User user = userOptional.orElseThrow(() -> new RuntimeException("User not found"));
            result = institutionRepository.findByUser(user.getId());
        }

        return result;
    }

    public List<Institution> getInstitutionsByUserId(final Long pUserId) {
        List<Institution> result = institutionRepository.findByUser(pUserId);
        return result;
    }

    public List<InstitutionItemListDTO> getAllInstitutionsToList(final String pUserName) {
        List<InstitutionItemListDTO> result = new ArrayList<InstitutionItemListDTO>();
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(pUserName);
        boolean isAdmin = false;
        boolean isTvetAdmin = false;
        boolean isIrexAdmin = false;

        if (userOptional.isPresent()) {
            User user = userOptional.orElseThrow(() -> new RuntimeException("User not found"));

            Set<Authority> authorities = user.getAuthorities();
            for (Authority authority : authorities) {
                if (authority.getName().equals(AuthoritiesConstants.ADMIN)) {
                    isAdmin = true;
                } else if (authority.getName().equals(AuthoritiesConstants.TVET_ADMIN)) {
                    isTvetAdmin = true;
                } else if (authority.getName().equals(AuthoritiesConstants.IREX_ADMIN)) {
                    isIrexAdmin = true;
                }
            }

            List<InstitutionItemListProjection> projections = new ArrayList<InstitutionItemListProjection>();
            if (isAdmin || isIrexAdmin) {
                projections = institutionRepository.findAllToList();;
            } else if (isTvetAdmin) {
                projections = institutionRepository.findAllToListByUser(user.getId());
            }
        
            for (InstitutionItemListProjection projection : projections) {
                InstitutionItemListDTO dto = new InstitutionItemListDTO();
                dto.setId(projection.getId());
                dto.setName(projection.getName());
                dto.setAcronym(projection.getAcronym());
                dto.setComment(projection.getComment());
                dto.setLogo(projection.getLogo());
                dto.setRegionName(projection.getRegionName());
                dto.setGovernorateName(projection.getGovernorateName());

                result.add(dto);
            }
        }


        
        return result;        
    }


    public Institution saveInstitution(Institution pInstitution, MultipartFile pLogoFile) throws IOException {
        if (pLogoFile != null) {
            pInstitution.setLogo(pLogoFile.getBytes());
        }
        return institutionRepository.save(pInstitution);
    }

    public InstitutionDeleteableResponseDTO isDeleteable(long pInstitutionId) {
        InstitutionDeleteableResponseDTO response = new InstitutionDeleteableResponseDTO(false);
        response.setRepliesCount(institutionRepository.countRepliesByInstitution(pInstitutionId));
        response.setSurveysToDoCount(surveyToDoRepository.countAllByInstitutionId(pInstitutionId));
        
        List<UserInstitutionDTO> users = userService.getAllByInstitution(pInstitutionId);
        for (UserInstitutionDTO user : users) {
            response.addUser(user.getFirstName() + " " + user.getLastName());
        }

        List<SurveyInstitutionDTO> surveys = surveyService.getAllByInstitution(pInstitutionId);
        for (SurveyInstitutionDTO survey : surveys) {
            response.addSurvey(survey.getSurveyName());
        }

        if (response.getUsers().size() == 0 && response.getSurveys().size() == 0 && 
            response.getRepliesCount() == 0 && response.getSurveysToDoCount() == 0) {
            return new InstitutionDeleteableResponseDTO(true);
        }

        return response;
    }
     
    @Transactional
    public void deleteInstitution(long pInstitutionId) {
        try {
            institutionRepository.deleteLinksWithSurveys(pInstitutionId);
            institutionRepository.deleteLinksWithUsers(pInstitutionId);
            institutionRepository.deleteLinksWithAvailableFacilities(pInstitutionId);
            institutionRepository.deleteLinksWithTrainingPrograms(pInstitutionId);
            surveyToDoRepository.deleteAllByInstitution(pInstitutionId);
            replyService.deleteAllByInstitution(pInstitutionId);
            institutionRepository.deleteById(pInstitutionId);
        } catch (Exception e) {
            throw new RuntimeException("Error occurred while deleting the Instituion", e);
        }
    }

    /*
     * Check if all forms of each institution for year received are approved
     * To do this, we can check the status of the forms of type data_analysis to all sections (1-5)
     */
    public List<InstitutionHasAllSectionsApprovedDTO> checkAllFormsByYearAreApproved(List<Long> pInstitutionIds, int pYear) {
        List<InstitutionHasAllSectionsApprovedDTO> response = new ArrayList<InstitutionHasAllSectionsApprovedDTO>();
        Boolean sectionsStatus[];
        Integer sectionNumber = 0;
        for (Long institutionId : pInstitutionIds) {
            InstitutionHasAllSectionsApprovedDTO dto = new InstitutionHasAllSectionsApprovedDTO(false, institutionId, pYear);
            sectionsStatus = new Boolean[]{null, false, false, false, false, false};

            List<SurveyToDoBasicProjection> projections = surveyToDoRepository.findAllDataAnalysisApproveByInstitutionAndYear(institutionId, pYear);

            if (projections.size() == 5) {
                for (SurveyToDoBasicProjection projection : projections) {
                    sectionNumber = projection.getSurveySectionNumber();
                    if (sectionNumber > 0 && sectionNumber < 6) {
                        sectionsStatus[sectionNumber] = true;
                    }
                }
                dto.setHasAllSectionsApproved(sectionsStatus[1] && sectionsStatus[2] && sectionsStatus[3] && sectionsStatus[4] && sectionsStatus[5]);
            }
            response.add(dto);
        }
        return response;
    }
     
}
