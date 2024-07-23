package org.irex.forsah.service;

import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.projections.InstitutionProjection;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.dto.InstitutionDTO;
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

    public List<InstitutionDTO> getInstitutionsByUserRol(final String pUserName) {
        List<InstitutionDTO> result = new ArrayList<InstitutionDTO>();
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
                InstitutionDTO dto = new InstitutionDTO(projection.getId(), projection.getName(), projection.getAcronym());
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


    public Institution saveInstitution(Institution pInstitution, MultipartFile pLogoFile) throws IOException {
        if (pLogoFile != null) {
            pInstitution.setLogo(pLogoFile.getBytes());
        }
        return institutionRepository.save(pInstitution);
    }
}
