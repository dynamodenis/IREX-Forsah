package org.irex.forsah.service;

import org.irex.forsah.domain.Question;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.charts.BarChartDTO;
import org.irex.forsah.service.dto.charts.RadarChartDTO;
import org.irex.forsah.service.dto.charts.RadarData;
import org.irex.forsah.service.dto.charts.RadarIndicator;
import org.irex.forsah.service.dto.charts.ChartLegend;
import org.irex.forsah.service.dto.charts.RadarSeries;
import org.irex.forsah.service.interfaces.ChartsService;
import org.springframework.stereotype.Service;

import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

@Service
public class ChartsServiceImpl implements ChartsService {
    private final ReplyDetailsRepository replyDetailsRepository;
    private final QuestionRepository questionsRepository;
    private final UserService userService;

    public ChartsServiceImpl(ReplyDetailsRepository replyDetailsRepository, QuestionRepository questionsRepository, UserService userService) {
        this.replyDetailsRepository = replyDetailsRepository;
        this.questionsRepository = questionsRepository;
        this.userService = userService;
    }

    @Override
    public RadarChartDTO    getRadarChart(ForsahFilter filter) {
        RadarChartDTO radar = new RadarChartDTO();
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(filter.getLoginName());

        List<Question> questions = questionsRepository.findAll();

        List<Object[]> result = null;

        if (userOptional.orElseThrow().getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.ADMIN)
            || a.getName().equals(AuthoritiesConstants.IREX_ADMIN))) {
            result = replyDetailsRepository.findAllScores();
        } else if (userOptional.orElseThrow().getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.TVET_ADMIN))) {
            result = replyDetailsRepository.findScoresByUser(userOptional.orElseThrow().getId());
        }


        Set<QueryResult> queryResults = new LinkedHashSet<>();
        assert result != null;
        for (Object[] row : result) {
            String section = "";
            String str = row[1].toString();
            int firstSlash = str.indexOf("/");
            int secondSlash = str.indexOf("/", firstSlash + 1);
            String rootPath = str.substring(0, secondSlash);
            Optional<Question> matchingQuestion = questions.stream()
                .filter(question -> question.getKoboXPath().equals(rootPath)).findFirst();

            if (matchingQuestion.isPresent()) {
                section = matchingQuestion.orElseThrow().getQuestion();
            }

            //TODO: Refactor this code to use a POJO class instead of using the same file
            /* *
                QueryResul class i defined in this same file I could dbe moved to a separate POJO file
                Create a list of QueryResult objects
            * */

            QueryResult queryResult = new QueryResult(row[0].toString(), row[1].toString(), row[2].toString(), section);
            queryResults.add(queryResult);
        }

        Map<String, Set<RadarData>> institutionDataMap = new LinkedHashMap<>();
        Set<RadarIndicator> indicators = new LinkedHashSet<>();
        ChartLegend legend = new ChartLegend();
        Set<RadarSeries> seriesList = new LinkedHashSet<>();

        for (QueryResult entry : queryResults) {
            String matchingQuestion = entry.getMatchingQuestion();
            String institution = entry.getInstitution();
            Integer value = Integer.valueOf(entry.getReplyTxt());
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
                Set<RadarData> newRadarDataSet = new LinkedHashSet<>();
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

    @Override
    public BarChartDTO getBarChart(ForsahFilter filter) {
        return null;
    }

}

class QueryResult {
    private String replyTxt;
    private String path;
    private String institution;
    private String matchingQuestion;

    public QueryResult(String replyTxt, String path, String institution, String matchingQuestion) {
        this.replyTxt = replyTxt;
        this.path = path;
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

