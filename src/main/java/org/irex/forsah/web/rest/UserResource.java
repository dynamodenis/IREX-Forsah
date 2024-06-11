package org.irex.forsah.web.rest;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Pattern;

import java.net.URI;
import java.net.URISyntaxException;
import java.util.*;
import java.util.stream.Collectors;

import org.gaul.modernizer_maven_annotations.SuppressModernizer;
import org.irex.forsah.config.Constants;
import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.UserRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.InstitutionService;
import org.irex.forsah.service.MailService;
import org.irex.forsah.service.UserNamesCannotBeEmptyException;
import org.irex.forsah.service.UserService;
import org.irex.forsah.service.dto.AdminUserDTO;
import org.irex.forsah.service.dto.ResponseDTO;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.irex.forsah.web.rest.errors.EmailAlreadyUsedException;
import org.irex.forsah.web.rest.errors.LoginAlreadyUsedException;
import org.irex.forsah.web.rest.errors.UnauthorizedAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;
import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.PaginationUtil;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing users.
 * <p>
 * This class accesses the {@link org.irex.forsah.domain.User} entity, and needs to fetch its collection of authorities.
 * <p>
 * For a normal use-case, it would be better to have an eager relationship between User and Authority,
 * and send everything to the client side: there would be no View Model and DTO, a lot less code, and an outer-join
 * which would be good for performance.
 * <p>
 * We use a View Model and a DTO for 3 reasons:
 * <ul>
 * <li>We want to keep a lazy association between the user and the authorities, because people will
 * quite often do relationships with the user, and we don't want them to get the authorities all
 * the time for nothing (for performance reasons). This is the #1 goal: we should not impact our users'
 * application because of this use-case.</li>
 * <li> Not having an outer join causes n+1 requests to the database. This is not a real issue as
 * we have by default a second-level cache. This means on the first HTTP call we do the n+1 requests,
 * but then all authorities come from the cache, so in fact it's much better than doing an outer join
 * (which will get lots of data from the database, for each HTTP call).</li>
 * <li> As this manages users, for security reasons, we'd rather have a DTO layer.</li>
 * </ul>
 * <p>
 * Another option would be to have a specific JPA entity graph to handle this case.
 */
@RestController
@RequestMapping("/api/admin")
public class UserResource {
    private static final List<String> ALLOWED_ORDERED_PROPERTIES = Collections.unmodifiableList(
        Arrays.asList(
            "id",
            "login",
            "firstName",
            "lastName",
            "email",
            "activated",
            "langKey",
            "createdBy",
            "createdDate",
            "lastModifiedBy",
            "lastModifiedDate"
        )
    );

    private final Logger log = LoggerFactory.getLogger(UserResource.class);

    @Value("${jhipster.clientApp.name}")
    private String applicationName;


    @Value("${spring.underTest}")
    private Boolean underTest;
    private final UserService userService;
    private final InstitutionService institutionService;

    private final UserRepository userRepository;

    private final MailService mailService;

    public UserResource(UserService userService, UserRepository userRepository, MailService mailService, InstitutionService institutionService) {
        this.userService = userService;
        this.userRepository = userRepository;
        this.mailService = mailService;
        this.institutionService = institutionService;
    }

    /**
     * {@code POST  /admin/users}  : Creates a new user.
     * <p>
     * Creates a new user if the login and email are not already used, and sends an
     * mail with an activation code.
     * The user needs to be activated.
     *
     * @param pUserDTO the user to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new user, or with status {@code 400 (Bad Request)} if the login or email is already in use.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     * @throws BadRequestAlertException {@code 400 (Bad Request)} if the login or email is already in use.
     */
    @PostMapping("/users")
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN + "', '" + AuthoritiesConstants.TVET_ADMIN + "')")
    public ResponseEntity<User> createUser(@Valid @RequestBody AdminUserDTO pUserDTO, HttpServletRequest request) throws URISyntaxException {
        log.debug("REST request to save User : {}", pUserDTO);

        List<String> requestUserRoles = AuthenticateController.getCurrentUserRoles();
        if (requestUserRoles.contains(AuthoritiesConstants.TVET_ADMIN)) {
            if (pUserDTO.getAuthorities() != null && pUserDTO.getAuthorities().size() > 0) {
                if (pUserDTO.getAuthorities().contains(AuthoritiesConstants.TVET_USER) == false) {
                    throw new UnauthorizedAlertException("TVET Admin cannot create an user with a different rol of TVET Data Collector", "userManagement", "TVETAdminRoleNotAllowed");
                }
            }
        } else if (requestUserRoles.contains(AuthoritiesConstants.IREX_ADMIN)) {
            if (pUserDTO.getAuthorities() != null && pUserDTO.getAuthorities().size() > 0) {
                if (pUserDTO.getAuthorities().contains(AuthoritiesConstants.IREX_USER) == false && pUserDTO.getAuthorities().contains(AuthoritiesConstants.TVET_ADMIN) == false) {
                    throw new UnauthorizedAlertException("IREX Admin cannot create an user with a different rol of IREX Data Collector or TVET Admin", "userManagement", "IREXAdminRoleNotAllowed");
                }
            }
        }

        if (pUserDTO.getId() != null) {
            throw new BadRequestAlertException("A new user cannot already have an ID", "userManagement", "idexists");
            // Lowercase the user login before comparing with database
        } else if (pUserDTO.getLogin() == null || pUserDTO.getLogin().isEmpty() || pUserDTO.getFirstName() == null || pUserDTO.getFirstName().isEmpty() || pUserDTO.getLastName() == null || pUserDTO.getLastName().isEmpty()) {
            throw new UserNamesCannotBeEmptyException();
        } else if (userRepository.findOneByLogin(pUserDTO.getLogin().toLowerCase()).isPresent()) {
            throw new LoginAlreadyUsedException();
        } else if (userRepository.findOneByEmailIgnoreCase(pUserDTO.getEmail()).isPresent()) {
            throw new EmailAlreadyUsedException();
        } else {
            String requestUser = "";
            if (requestUserRoles.contains(AuthoritiesConstants.TVET_ADMIN)) {
                requestUser = request.getRemoteUser();
            }
            User newUser = userService.createUser(pUserDTO, requestUser);
            if (!isUnderTesting()) {
                mailService.sendPasswordResetMail(newUser);
            }
            return ResponseEntity
                .created(new URI("/api/admin/users/" + newUser.getLogin()))
                .headers(HeaderUtil.createAlert(applicationName, "userManagement.created", newUser.getLogin()))
                .body(newUser);
        }
    }


    @GetMapping("/users/resend-activation-email/{pUsername}")
    @SuppressModernizer
    public ResponseEntity<ResponseDTO> resendActivationEmail(@PathVariable("pUsername") @Pattern(regexp = Constants.LOGIN_REGEX) String pUsername) throws URISyntaxException {
        log.debug("REST request to save User : {}", pUsername);
        String resultMsg = "";
        ResponseDTO response = null;
        ResponseEntity<ResponseDTO> responseEntity = null;

        Optional<User> existingUser = userRepository.findOneByLogin(pUsername);

        if (existingUser.isEmpty()) {
            resultMsg = "Username not found!";
            response = new ResponseDTO(resultMsg, null, true);
            responseEntity = new ResponseEntity<ResponseDTO>(response, HttpStatus.NOT_FOUND);
        } else {
            if (existingUser.get().isActivated()) {
                resultMsg = "User already activated!";
                response = new ResponseDTO(resultMsg, null, true);
                responseEntity = new ResponseEntity<ResponseDTO>(response, HttpStatus.BAD_REQUEST);
            } else {
                try {
                    mailService.sendActivationEmail(existingUser.get());
                    response = new ResponseDTO("", "", false);
                    responseEntity = new ResponseEntity<ResponseDTO>(response, HttpStatus.OK);
                } catch (Exception e) {
                    response = new ResponseDTO(e.getMessage(), "", true);
                    responseEntity = new ResponseEntity<ResponseDTO>(response, HttpStatus.INTERNAL_SERVER_ERROR);
                }
            }
        }
        return responseEntity;
    }



    /**
     * {@code PUT /admin/users} : Updates an existing User.
     *
     * @param pUserDTO the user to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated user.
     * @throws EmailAlreadyUsedException {@code 400 (Bad Request)} if the email is already in use.
     * @throws LoginAlreadyUsedException {@code 400 (Bad Request)} if the login is already in use.
     */
    @PutMapping("/users")
    @SuppressModernizer
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN + "', '" + AuthoritiesConstants.TVET_ADMIN + "')")
    public ResponseEntity<AdminUserDTO> updateUser(@Valid @RequestBody AdminUserDTO pUserDTO, HttpServletRequest request) {
        log.debug("REST request to update User : {}", pUserDTO);
        if (pUserDTO.getLogin() == null || pUserDTO.getLogin().isEmpty() || pUserDTO.getFirstName() == null || pUserDTO.getFirstName().isEmpty() || pUserDTO.getLastName() == null || pUserDTO.getLastName().isEmpty()) {
            throw new UserNamesCannotBeEmptyException();
        }
        Optional<User> existingUser = userRepository.findOneByEmailIgnoreCase(pUserDTO.getEmail());
        if (existingUser.isPresent() && (!existingUser.orElseThrow().getId().equals(pUserDTO.getId()))) {
            throw new EmailAlreadyUsedException();
        }
        existingUser = userRepository.findOneByLogin(pUserDTO.getLogin().toLowerCase());
        if (existingUser.isPresent() && (!existingUser.orElseThrow().getId().equals(pUserDTO.getId()))) {
            throw new LoginAlreadyUsedException();
        }

        String usernameRequester = request.getRemoteUser();
        if (usernameRequester != null && usernameRequester.equals(pUserDTO.getLogin()) == false) {
            List<String> requestUserRoles = AuthenticateController.getCurrentUserRoles();
            if (requestUserRoles.contains(AuthoritiesConstants.TVET_ADMIN)) {
                pUserDTO.setLinkedInstitutions(null);
                if (pUserDTO.getAuthorities() != null && pUserDTO.getAuthorities().size() > 0) {
                    Optional<AdminUserDTO> userDB = userService.getUserWithAuthoritiesByLogin(pUserDTO.getLogin()).map(AdminUserDTO::new);
                    Set<String> userDBAuthorities = userDB.get().getAuthorities();
                    // First check on the data base user
                    if (existingUser.isPresent() && userDBAuthorities != null && userDBAuthorities.size() > 0) {
                        if (userDBAuthorities.contains(AuthoritiesConstants.TVET_USER) == false) {
                            throw new UnauthorizedAlertException("TVET Admin cannot update an user with a different rol of TVET Data Collector", "userManagement", "TVETAdminRoleNotAllowed");
                        }
                    }
                    // Then check on the received user
                    if (pUserDTO.getAuthorities().contains(AuthoritiesConstants.TVET_USER) == false) {
                        throw new UnauthorizedAlertException("TVET Admin cannot update an user with a different rol of TVET Data Collector", "userManagement", "TVETAdminRoleNotAllowed");
                    }
                }
            } else if (requestUserRoles.contains(AuthoritiesConstants.IREX_ADMIN)) {
                if (pUserDTO.getAuthorities() != null && pUserDTO.getAuthorities().size() > 0) {
                    Optional<AdminUserDTO> userDB = userService.getUserWithAuthoritiesByLogin(pUserDTO.getLogin()).map(AdminUserDTO::new);
                    Set<String> userDBAuthorities = userDB.get().getAuthorities();
                    // First check on the data base user
                    if (existingUser.isPresent() && userDBAuthorities != null && userDBAuthorities.size() > 0) {
                        if (userDBAuthorities.contains(AuthoritiesConstants.IREX_USER) == false && userDBAuthorities.contains(AuthoritiesConstants.TVET_ADMIN) == false) {
                            throw new UnauthorizedAlertException("IREX Admin cannot update an user with a different rol of IREX Data Collector or TVET Admin", "userManagement", "IREXAdminRoleNotAllowed");
                        }
                    }
                    // Then check on the received user
                    if (pUserDTO.getAuthorities().contains(AuthoritiesConstants.IREX_USER) == false && pUserDTO.getAuthorities().contains(AuthoritiesConstants.TVET_ADMIN) == false) {
                        throw new UnauthorizedAlertException("IREX Admin cannot update an user with a different rol of IREX Data Collector or TVET Admin", "userManagement", "IREXAdminRoleNotAllowed");
                    }
                }
            }
        }


        Optional<AdminUserDTO> updatedUser = userService.updateUser(pUserDTO);

        return ResponseUtil.wrapOrNotFound(
            updatedUser,
            HeaderUtil.createAlert(applicationName, "userManagement.updated", pUserDTO.getLogin())
        );
    }

    /**
     * {@code GET /admin/users} : get all users with all the details - calling this are only allowed for the administrators.
     *
     * @param pageable the pagination information.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body all users.
     */
    @GetMapping("/users")
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN + "', '" + AuthoritiesConstants.TVET_ADMIN + "')")
    public ResponseEntity<List<AdminUserDTO>> getAllUsers(@org.springdoc.core.annotations.ParameterObject Pageable pageable) {
        log.debug("REST request to get all User for an admin");
        if (!onlyContainsAllowedProperties(pageable)) {
            return ResponseEntity.badRequest().build();
        }

        Page<AdminUserDTO> page = null;
        List<String> requestUserRoles = AuthenticateController.getCurrentUserRoles();
        if (requestUserRoles.contains(AuthoritiesConstants.ADMIN)) {
            page = userService.getAllManagedUsers(pageable);
        } else if (requestUserRoles.contains(AuthoritiesConstants.TVET_ADMIN)) {
            Set<Authority> authorities = new HashSet<>();
            Authority authority = new Authority(AuthoritiesConstants.TVET_USER);
            authorities.add(authority);
            page = userService.getAllManagedUsersByRole(pageable, authorities);
        } else if (requestUserRoles.contains(AuthoritiesConstants.IREX_ADMIN)) {
            Set<Authority> authorities = new HashSet<>();
            Authority authority = new Authority(AuthoritiesConstants.IREX_USER);
            authorities.add(authority);
            authority = new Authority(AuthoritiesConstants.TVET_ADMIN);
            authorities.add(authority);
            page = userService.getAllManagedUsersByRole(pageable, authorities);
        }

        HttpHeaders headers = PaginationUtil.generatePaginationHttpHeaders(ServletUriComponentsBuilder.fromCurrentRequest(), page);
        return new ResponseEntity<>(page.getContent(), headers, HttpStatus.OK);
    }

    private boolean onlyContainsAllowedProperties(Pageable pageable) {
        return pageable.getSort().stream().map(Sort.Order::getProperty).allMatch(ALLOWED_ORDERED_PROPERTIES::contains);
    }

    /**
     * {@code GET /admin/users/:login} : get the "login" user.
     *
     * @param login the login of the user to find.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the "login" user, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/users/{login}")
    @SuppressModernizer
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN + "', '" + AuthoritiesConstants.TVET_ADMIN + "')")
    public ResponseEntity<AdminUserDTO> getUser(@PathVariable("login") @Pattern(regexp = Constants.LOGIN_REGEX) String login, HttpServletRequest request) {
        log.debug("REST request to get User : {}", login);

        Optional<AdminUserDTO> user = userService.getUserWithAuthoritiesByLogin(login).map(AdminUserDTO::new);
        if (user.isPresent()) {
            String usernameRequester = request.getRemoteUser();
            if (usernameRequester != null && usernameRequester.equals(login) == false) {
                List<String> requestUserRoles = AuthenticateController.getCurrentUserRoles();
                if (requestUserRoles.contains(AuthoritiesConstants.TVET_ADMIN)) {
                    if (user.get().getAuthorities() != null && user.get().getAuthorities().size() > 0) {
                        if (user.get().getAuthorities().contains(AuthoritiesConstants.TVET_USER) == false) {
                            throw new UnauthorizedAlertException("TVET Admin cannot get an user with a different rol of TVET Data Collector", "userManagement", "TVETAdminRoleNotAllowed");
                        }
                    }
                } else if (requestUserRoles.contains(AuthoritiesConstants.IREX_ADMIN)) {
                    if (user.get().getAuthorities() != null && user.get().getAuthorities().size() > 0) {
                        if (user.get().getAuthorities().contains(AuthoritiesConstants.IREX_USER) == false && user.get().getAuthorities().contains(AuthoritiesConstants.TVET_ADMIN) == false) {
                            throw new UnauthorizedAlertException("IREX Admin cannot get an user with a different rol of IREX Data Collector or TVET Admin", "userManagement", "IREXAdminRoleNotAllowed");
                        }
                    }
                }
            }            
            List<Institution> institutions = institutionService.getInstitutionsByUserId(user.get().getId());
            user.get().setLinkedInstitutions(institutions.stream().map(Institution::getName).collect(Collectors.toSet()));
        }

        return ResponseUtil.wrapOrNotFound(user);
    }

    /**
     * {@code DELETE /admin/users/:login} : delete the "login" User.
     *
     * @param login the login of the user to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/users/{login}")
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN + "')")
    public ResponseEntity<Void> deleteUser(@PathVariable("login") @Pattern(regexp = Constants.LOGIN_REGEX) String login) {
        log.debug("REST request to delete User: {}", login);
        userService.deleteUser(login);
        return ResponseEntity.noContent().headers(HeaderUtil.createAlert(applicationName, "userManagement.deleted", login)).build();
    }

    public boolean isUnderTesting() {
        if (underTest == null) {
            return false;
        }
        return underTest;
    }

}
