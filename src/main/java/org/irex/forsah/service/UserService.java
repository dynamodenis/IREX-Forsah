package org.irex.forsah.service;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.*;
import java.util.stream.Collectors;

import org.irex.forsah.config.Constants;
import org.irex.forsah.domain.Authority;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.AuthorityRepository;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.UserRepository;
import org.irex.forsah.repository.projections.UserInstitutionProjection;
import org.irex.forsah.security.SecurityUtils;
import org.irex.forsah.service.dto.AdminUserDTO;
import org.irex.forsah.service.dto.UserDTO;
import org.irex.forsah.service.dto.UserInstitutionDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.cache.CacheManager;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import tech.jhipster.security.RandomUtil;

/**
 * Service class for managing users.
 */
@Service
@Transactional
public class UserService{

    private final Logger log = LoggerFactory.getLogger(UserService.class);

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthorityRepository authorityRepository;
    private final CacheManager cacheManager;
    private final InstitutionRepository institutionRepository;

    public UserService(
        UserRepository userRepository,
        PasswordEncoder passwordEncoder,
        AuthorityRepository authorityRepository,
        InstitutionRepository institutionRepository,
        CacheManager cacheManager
    ) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.authorityRepository = authorityRepository;
        this.institutionRepository = institutionRepository;
        this.cacheManager = cacheManager;
    }

    public Optional<User> activateRegistration(String pKey) {
        log.debug("Activating user for activation key {}", pKey);
        return userRepository
            .findOneByActivationKey(pKey)
            .map(user -> {
                // activate given user for the registration key.
                user.setActivated(true);
                user.setActivationKey(null);
                this.clearUserCaches(user);
                log.debug("Activated user: {}", user);
                return user;
            });
    }


    public Optional<User> completePasswordReset(String newPassword, String key) {
        log.debug("Reset user password for reset key {}", key);
        return userRepository
            .findOneByResetKey(key)
            .filter(user -> user.getResetDate().isAfter(Instant.now().minus(1, ChronoUnit.DAYS)))
            .map(user -> {
                user.setPassword(passwordEncoder.encode(newPassword));
                user.setResetKey(null);
                user.setResetDate(null);
                this.clearUserCaches(user);
                return user;
            });
    }

    public Optional<User> requestPasswordReset(String mail) {
        return userRepository
            .findOneByEmailIgnoreCase(mail)
            .filter(User::isActivated)
            .map(user -> {
                user.setResetKey(RandomUtil.generateResetKey());
                user.setResetDate(Instant.now());
                this.clearUserCaches(user);
                return user;
            });
    }

    // public User registerUser(AdminUserDTO userDTO, String password) {
    //     userRepository
    //         .findOneByLogin(userDTO.getLogin().toLowerCase())
    //         .ifPresent(existingUser -> {
    //             boolean removed = removeNonActivatedUser(existingUser);
    //             if (!removed) {
    //                 throw new UsernameAlreadyUsedException();
    //             }
    //         });
    //     userRepository
    //         .findOneByEmailIgnoreCase(userDTO.getEmail())
    //         .ifPresent(existingUser -> {
    //             boolean removed = removeNonActivatedUser(existingUser);
    //             if (!removed) {
    //                 throw new EmailAlreadyUsedException();
    //             }
    //         });
    //     User newUser = new User();
    //     String encryptedPassword = passwordEncoder.encode(password);
    //     newUser.setLogin(userDTO.getLogin().toLowerCase());
    //     // new user gets initially a generated password
    //     newUser.setPassword(encryptedPassword);
    //     newUser.setFirstName(userDTO.getFirstName());
    //     newUser.setLastName(userDTO.getLastName());
    //     if (userDTO.getEmail() != null) {
    //         newUser.setEmail(userDTO.getEmail().toLowerCase());
    //     }
    //     newUser.setImageUrl(userDTO.getImageUrl());
    //     newUser.setLangKey(userDTO.getLangKey());
    //     // new user is not active
    //     newUser.setActivated(false);
    //     // new user gets registration key
    //     newUser.setActivationKey(RandomUtil.generateActivationKey());
    //     Set<Authority> authorities = new HashSet<>();
    //     authorityRepository.findById(AuthoritiesConstants.USER).ifPresent(authorities::add);
    //     newUser.setAuthorities(authorities);
    //     userRepository.save(newUser);
    //     this.clearUserCaches(newUser);
    //     log.debug("Created Information for User: {}", newUser);
    //     return newUser;
    // }

    private boolean removeNonActivatedUser(User existingUser) {
        if (existingUser.isActivated()) {
            return false;
        }
        userRepository.delete(existingUser);
        userRepository.flush();
        this.clearUserCaches(existingUser);
        return true;
    }

    public User createUser(AdminUserDTO userDTO) {
        return createUser(userDTO, "");
    }

    /**
     * Create a new user.
     * @param userDTO
     * @param usernameTVETAdminRequester: username of the TVET Admin who requested the creation of the user
     * It is assumed that if the parameter usernameTVETAdminRequester has a value, it corresponds to a user whose role is TVET Admin
     * @return
     */
    public User createUser(AdminUserDTO userDTO, String usernameTVETAdminRequester) {
        User user = new User();
        user.setLogin(userDTO.getLogin().toLowerCase());
        user.setFirstName(userDTO.getFirstName());
        user.setLastName(userDTO.getLastName());
        if (userDTO.getEmail() != null) {
            user.setEmail(userDTO.getEmail().toLowerCase());
        }
        user.setImageUrl(userDTO.getImageUrl());
        if (userDTO.getLangKey() == null) {
            user.setLangKey(Constants.DEFAULT_LANGUAGE);
        } else {
            user.setLangKey(userDTO.getLangKey());
        }
        String encryptedPassword = passwordEncoder.encode(RandomUtil.generatePassword());
        user.setPassword(encryptedPassword);
        user.setResetKey(RandomUtil.generateResetKey());
        user.setResetDate(Instant.now());
        user.setActivated(true);
        if (userDTO.getAuthorities() != null) {
            Set<Authority> authorities = userDTO
                .getAuthorities()
                .stream()
                .map(authorityRepository::findById)
                .filter(Optional::isPresent)
                .map(Optional::get)
                .collect(Collectors.toSet());
            user.setAuthorities(authorities);
        }
        
        // It is assumed that if the parameter usernameTVETAdminRequester has a value, it corresponds to a user whose role is TVET Admin
        if (usernameTVETAdminRequester != "") {
            Optional<User> userTVETAdminRequester = userRepository.findOneByLogin(usernameTVETAdminRequester);
            List<Institution> institutions = institutionRepository.findByUser(userTVETAdminRequester.orElse(null).getId()); 
            Set<Institution> institutionsSet = new HashSet<>(institutions);
            user.setInstitutions(institutionsSet);
        } else if (userDTO.getLinkedInstitutions() != null) {
            Set<Institution> institutions = new HashSet<>();
            if (userDTO.getLinkedInstitutions().size() > 0)
            {
                for (String institutionId : userDTO.getLinkedInstitutions()) {
                    Optional<Institution> institution = institutionRepository.findById(Long.parseLong(institutionId));
                    institution.ifPresent(institutions::add);
                }
            }
            user.setInstitutions(institutions);
        }
        
        userRepository.save(user);
        this.clearUserCaches(user);

        log.debug("Created Information for User: {}", user);
        return user;
    }


    /**
     * Update all information for a specific user, and return the modified user.
     *
     * @param userDTO user to update.
     * @return updated user.
     */
    public Optional<AdminUserDTO> updateUser(AdminUserDTO userDTO) {
        return Optional
            .of(userRepository.findById(userDTO.getId()))
            .filter(Optional::isPresent)
            .map(Optional::get)
            .map(user -> {
                this.clearUserCaches(user);
                user.setLogin(userDTO.getLogin().toLowerCase());
                user.setFirstName(userDTO.getFirstName());
                user.setLastName(userDTO.getLastName());
                if (userDTO.getEmail() != null) {
                    user.setEmail(userDTO.getEmail().toLowerCase());
                }
                user.setImageUrl(userDTO.getImageUrl());
                user.setActivated(userDTO.isActivated());
                user.setLangKey(userDTO.getLangKey());
                Set<Authority> managedAuthorities = user.getAuthorities();
                managedAuthorities.clear();
                userDTO
                    .getAuthorities()
                    .stream()
                    .map(authorityRepository::findById)
                    .filter(Optional::isPresent)
                    .map(Optional::get)
                    .forEach(managedAuthorities::add);

                if (userDTO.getLinkedInstitutions() != null) {
                    Set<Institution> institutions = new HashSet<>();
                    if (userDTO.getLinkedInstitutions().size() > 0)
                    {
                        for (String institutionId : userDTO.getLinkedInstitutions()) {
                            Optional<Institution> institution = institutionRepository.findById(Long.parseLong(institutionId));
                            institution.ifPresent(institutions::add);
                        }
                    }
                    user.setInstitutions(institutions);
                }

                userRepository.save(user);
                this.clearUserCaches(user);
                log.debug("Changed Information for User: {}", user);
                return user;
            })
            .map(AdminUserDTO::new);
    }

    public void deleteUser(String login) {
        userRepository
            .findOneByLogin(login)
            .ifPresent(user -> {
                userRepository.delete(user);
                this.clearUserCaches(user);
                log.debug("Deleted User: {}", user);
            });
    }

    /**
     * Update basic information (first name, last name, email, language) for the current user.
     *
     * @param firstName first name of user.
     * @param lastName  last name of user.
     * @param email     email id of user.
     * @param langKey   language key.
     * @param imageUrl  image URL of user.
     */
    public void updateUser(String firstName, String lastName, String email, String langKey, String imageUrl) {
        SecurityUtils
            .getCurrentUserLogin()
            .flatMap(userRepository::findOneByLogin)
            .ifPresent(user -> {
                user.setFirstName(firstName);
                user.setLastName(lastName);
                if (email != null) {
                    user.setEmail(email.toLowerCase());
                }
                user.setLangKey(langKey);
                user.setImageUrl(imageUrl);
                userRepository.save(user);
                this.clearUserCaches(user);
                log.debug("Changed Information for User: {}", user);
            });
    }

    @Transactional
    public void changePassword(String currentClearTextPassword, String newPassword) {
        SecurityUtils
            .getCurrentUserLogin()
            .flatMap(userRepository::findOneByLogin)
            .ifPresent(user -> {
                String currentEncryptedPassword = user.getPassword();
                if (!passwordEncoder.matches(currentClearTextPassword, currentEncryptedPassword)) {
                    throw new InvalidPasswordException();
                }
                String encryptedPassword = passwordEncoder.encode(newPassword);
                user.setPassword(encryptedPassword);
                this.clearUserCaches(user);
                log.debug("Changed password for User: {}", user);
            });
    }

    @Transactional(readOnly = true)
    public Page<AdminUserDTO> getAllManagedUsers(Pageable pageable) {
        return userRepository.findAll(pageable).map(AdminUserDTO::new);
    }

    @Transactional(readOnly = true)
    public Page<AdminUserDTO> getAllManagedUsersByRole(Pageable pageable, Set<Authority> authorities) {
        return userRepository.findByAuthorities(pageable, authorities).map(AdminUserDTO::new);
    }

    @Transactional(readOnly = true)
    public Page<UserDTO> getAllPublicUsers(Pageable pageable) {
        return userRepository.findAllByIdNotNullAndActivatedIsTrue(pageable).map(UserDTO::new);
    }

    @Transactional(readOnly = true)
    public Optional<User> getUserWithAuthoritiesByLogin(String login) {
        return userRepository.findOneWithAuthoritiesByLogin(login);
    }

    @Transactional(readOnly = true)
    public Optional<User> getUserWithAuthorities() {
        return SecurityUtils.getCurrentUserLogin().flatMap(userRepository::findOneWithAuthoritiesByLogin);
    }

    /**
     * Not activated users should be automatically deleted after 3 days.
     * <p>
     * This is scheduled to get fired everyday, at 01:00 (am).
     */
    @Scheduled(cron = "0 0 1 * * ?")
    public void removeNotActivatedUsers() {
        userRepository
            .findAllByActivatedIsFalseAndActivationKeyIsNotNullAndCreatedDateBefore(Instant.now().minus(3, ChronoUnit.DAYS))
            .forEach(user -> {
                log.debug("Deleting not activated user {}", user.getLogin());
                userRepository.delete(user);
                this.clearUserCaches(user);
            });
    }

    /**
     * Gets a list of all the authorities.
     * @return a list of all the authorities.
     */
    @Transactional(readOnly = true)
    public List<String> getAuthorities() {
        return authorityRepository.findAll().stream().map(Authority::getName).toList();
    }

    private void clearUserCaches(User user) {
        Objects.requireNonNull(cacheManager.getCache(UserRepository.USERS_BY_LOGIN_CACHE)).evict(user.getLogin());
        if (user.getEmail() != null) {
            Objects.requireNonNull(cacheManager.getCache(UserRepository.USERS_BY_EMAIL_CACHE)).evict(user.getEmail());
        }
    }

    public List<UserInstitutionDTO> getAllByInstitution(Long institutionId) {
        List<UserInstitutionDTO> users = new ArrayList<>();

        List<UserInstitutionProjection> projections = userRepository.findAllByInstitution(institutionId);

        for (UserInstitutionProjection projection : projections) {
            UserInstitutionDTO dto = new UserInstitutionDTO();
            dto.setId(projection.getId());
            dto.setLogin(projection.getLogin());
            dto.setFirstName(projection.getFirstName());
            dto.setLastName(projection.getLastName());
            dto.setEmail(projection.getEmail());
            dto.setInstitutionId(projection.getInstitutionId());
            users.add(dto);
        }

        return users;
    }
}
