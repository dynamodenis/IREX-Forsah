package org.irex.forsah.service;

import org.irex.forsah.domain.Question;
import org.irex.forsah.domain.ReplyDetails;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.service.dto.charts.RadarChartDTO;
import org.irex.forsah.service.dto.charts.RadarData;
import org.irex.forsah.service.dto.charts.RadarIndicator;
import org.irex.forsah.service.dto.charts.RadarLegend;
import org.irex.forsah.service.dto.charts.RadarSeries;
import org.irex.forsah.service.interfaces.ChartsService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import java.util.Objects;

@Service
public class ChartsServiceImpl implements ChartsService {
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
        List<ReplyDetails> replyDetails = replyDetailsRepository.findAll();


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

            //TODO: Refactor this code to use a POJO class instead of using the same file
            /* *
                QueryResul class i defined in this same file I could dbe moved to a separate POJO file
                Create a list of QueryResult objects
            * */

            QueryResult queryResult = new QueryResult(row[0].toString(), row[1].toString(),
                row[2].toString(), row[3].toString(), section);
            queryResults.add(queryResult);
        }

        /* Group results by questions and institution */
        Map<CompositeKey, Integer> groupedResults = queryResults.stream()
            .collect(Collectors.groupingBy(r -> new CompositeKey(r.getMatchingQuestion(), r.getInstitution()),
                Collectors.summingInt(r -> Integer.parseInt(r.getReplyTxt()))));

        Map<String, Set<RadarData>> institutionDataMap = new HashMap<>();


        Set<RadarIndicator> indicators = new HashSet<>();
        RadarLegend legend = new RadarLegend();
        Set<RadarSeries> seriesList = new HashSet<>();

        for (Map.Entry<CompositeKey, Integer> entry : groupedResults.entrySet()) {
            CompositeKey key = entry.getKey();
            String matchingQuestion = key.getMatchingQuestion();
            String institution = key.getInstitution();
            Integer value = entry.getValue();
            RadarIndicator indicator = new RadarIndicator();
            indicator.setName(matchingQuestion.trim());
            int MAX_SCORE = 20;
            indicator.setMax(MAX_SCORE);
            indicators.add(indicator);
            if (institutionDataMap.containsKey(institution)) {
                institutionDataMap.get(institution).forEach(rData -> {
                    if (rData.getName().equals(institution)) {
                        rData.getValue().add(value);
                    }
                });
            } else {
                RadarData rData = new RadarData();
                rData.getValue().add(value);
                rData.setName(institution);
                Set<RadarData> newRadarDataSet = new HashSet<>();
                newRadarDataSet.add(rData);
                institutionDataMap.put(institution, newRadarDataSet);
            }

            /* Add the institution name to chart the legend*/
            legend.getData().add(institution);
        }

        /* Create a RadarSeries for each institution and add it to the seriesList */
        for (Map.Entry<String, Set<RadarData>> entry : institutionDataMap.entrySet()) {
            String institution = entry.getKey();
            Set<RadarData> rData = entry.getValue();
            RadarSeries rSeries = new RadarSeries();
            rSeries.setName(institution);
            rSeries.setType("radar");
            rSeries.setData(rData);
            seriesList.add(rSeries);
        }

        radar.setSeries(seriesList);
        radar.setIndicators(indicators);
        radar.setLegend(legend);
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

class CompositeKey {
    private String matchingQuestion;
    private String institution;

    public CompositeKey(String matchingQuestion, String institution) {
        this.matchingQuestion = matchingQuestion;
        this.institution = institution;
    }

    public String getMatchingQuestion() {
        return matchingQuestion;
    }

    public void setMatchingQuestion(String matchingQuestion) {
        this.matchingQuestion = matchingQuestion;
    }

    public String getInstitution() {
        return institution;
    }

    public void setInstitution(String institution) {
        this.institution = institution;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        CompositeKey that = (CompositeKey) o;
        return matchingQuestion.equals(that.matchingQuestion) && institution.equals(that.institution);
    }

    @Override
    public int hashCode() {
        return Objects.hash(matchingQuestion, institution);
    }
}
