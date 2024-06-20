package org.irex.forsah.service;

import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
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
    private static final double MAX_FILE_SIZE = 1.5 * 1024 * 1024; // 1.5 MB
    private static final String[] ALLOWED_MIME_TYPES = {"image/jpeg", "image/png", "image/gif"};


    private final InstitutionRepository institutionRepository;
    private final UserService userService;

    public InstitutionService(InstitutionRepository institutionRepository,
                              UserService userService) {
        this.institutionRepository = institutionRepository;
        this.userService = userService;
    }

    public List<Institution> getInstitutionsByUserRol(final String pUserName) {
        List<Institution> result = new ArrayList<Institution>();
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

            if (isAdmin || isIrexAdmin) {
                result = institutionRepository.findAll();
            } else if (isTvetAdmin) {
                result = institutionRepository.findByUser(user.getId());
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
            validateFile(pLogoFile);
            pInstitution.setLogo(pLogoFile.getBytes());
        }
        return institutionRepository.save(pInstitution);
    }


    public void validateFile(MultipartFile pFile) {
        
        if (pFile.getSize() > MAX_FILE_SIZE) {
            throw new BadRequestAlertException("File size exceeds the maximum limit of 3MB", "institution", "institutions.file.exceedsSize");
        }

        boolean isValidMimeType = false;
        for (String mimeType : ALLOWED_MIME_TYPES) {
            if (mimeType.equals(pFile.getContentType())) {
                isValidMimeType = true;
                break;
            }
        }

        if (!isValidMimeType) {
            throw new BadRequestAlertException("Invalid file type.", "institution", "institutions.file.invalidType");
        }
    }
}
