package org.irex.forsah.service;

import java.io.InputStream;
import java.io.ByteArrayInputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.thymeleaf.context.Context;
import org.thymeleaf.spring6.SpringTemplateEngine;
import tech.jhipster.config.JHipsterProperties;

import org.springframework.http.HttpHeaders;
import org.springframework.stereotype.Service;

import com.fasterxml.jackson.databind.ObjectMapper;

import org.irex.forsah.service.dto.RESTServResponseDTO;



/**
 * Service for REST operations.
 */
@Service
public class RESTService {

    private final Logger log = LoggerFactory.getLogger(SurveyService.class);

    public RESTService() {}

    public static RESTServResponseDTO GET(String pUrl, String pAuthorizationToken) {
        InputStream inputStream = new ByteArrayInputStream("is".getBytes());
        RESTServResponseDTO responseDTO = new RESTServResponseDTO();
        try {
            URL urlObj = new URL(pUrl);
            HttpURLConnection conn =  (HttpURLConnection) urlObj.openConnection();
            conn.setRequestMethod("GET");

            if (pAuthorizationToken != "") {
                conn.setRequestProperty("Authorization", pAuthorizationToken);
            }            
            conn.connect();

            responseDTO.setCode(conn.getResponseCode());
            
            if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                responseDTO.setResponse(conn.getInputStream());
            } else {
                responseDTO.setResponse(conn.getErrorStream());
            }            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return responseDTO;
    }
}
