package org.irex.forsah.service;

import org.irex.forsah.domain.Question;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.service.dto.RadarChartDTO;
import org.irex.forsah.service.dto.RadarIndicator;
import org.irex.forsah.service.interfaces.ChartsService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class ChartsServiceImpl implements ChartsService {
    private final Integer MAX_SCORE = 20;
    private final ReplyDetailsRepository replyDetailsRepository;
    private final QuestionRepository questionsRepository;

    public ChartsServiceImpl(ReplyDetailsRepository replyDetailsRepository, QuestionRepository questionsRepository) {
        this.replyDetailsRepository = replyDetailsRepository;
        this.questionsRepository = questionsRepository;
    }

    @Override
    public RadarChartDTO getRadarChart(String username) {
        RadarChartDTO radar = new RadarChartDTO();
        List<Question> questions = questionsRepository.findAll();
        List<Object[]> result = processCustomQuery();
        List<QueryResult> queryResults = new ArrayList<>();
        for (Object[] row : result) {
            String section = "";
            String str = row[1].toString();
            int firstSlash = str.indexOf("/");
            int secondSlash = str.indexOf("/", firstSlash + 1);
            String rootPath = str.substring(0, secondSlash);
            Optional<Question> matchingQuestion = questions.stream()
                .filter(question -> question.getKoboXPath().equals(rootPath)).findFirst();

            if (matchingQuestion.isPresent()) {
                section = matchingQuestion.get().getQuestion();
            }

            QueryResult queryResult = new QueryResult(row[0].toString(), row[1].toString(),
                row[2].toString(), row[3].toString(), section);
            queryResults.add(queryResult);
        }


        Map<String, Integer> groupedResults = queryResults.stream()
            .collect(Collectors.groupingBy(r -> r.getPath()
                    .substring(0, r.getPath().indexOf("/", r.getPath().indexOf("/") + 1)),
                Collectors.summingInt(r -> Integer.parseInt(r.getReplyTxt()))));


        RadarIndicator indicator = new RadarIndicator();
        indicator.setMax(MAX_SCORE);



        return radar;
    }


    public List<Object[]> processCustomQuery() {
        return replyDetailsRepository.findScores();
    }
}
class QueryResult {
    private String replyTxt;
    private String path;
    private String name;
    private String institution;
    private String matchingQuestion;

    public QueryResult(String replyTxt, String path, String name, String institution, String matchingQuestion) {
        this.replyTxt = replyTxt;
        this.path = path;
        this.name = name;
        this.institution = institution;
        this.matchingQuestion = matchingQuestion;
    }

    public String getReplyTxt() {
        return replyTxt;
    }

    public void setReplyTxt(String replyTxt) {
        this.replyTxt = replyTxt;
    }

    public String getPath() {
        return path;
    }

    public void setPath(String path) {
        this.path = path;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getInstitution() {
        return institution;
    }

    public void setInstitution(String institution) {
        this.institution = institution;
    }

    public String getMatchingQuestion() {
        return matchingQuestion;
    }

    public void setMatchingQuestion(String matchingQuestion) {
        this.matchingQuestion = matchingQuestion;
    }
}
