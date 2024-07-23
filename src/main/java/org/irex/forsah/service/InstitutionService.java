package org.irex.forsah.service;

import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.projections.InstitutionItemListProjection;
import org.irex.forsah.repository.projections.InstitutionProjection;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.dto.InstitutionItemListDTO;
import org.irex.forsah.service.dto.InstitutionMiniDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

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

    public InstitutionService(InstitutionRepository institutionRepository,
                              UserService userService) {
        this.institutionRepository = institutionRepository;
        this.userService = userService;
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
}
