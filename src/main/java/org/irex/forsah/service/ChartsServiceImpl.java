package org.irex.forsah.service;

import org.aspectj.lang.annotation.Before;
import org.irex.forsah.domain.Question;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.charts.BarChartDTO;
import org.irex.forsah.service.dto.charts.BarChartDrillDown;
import org.irex.forsah.service.dto.charts.RadarChartDTO;
import org.irex.forsah.service.dto.charts.SeriesData;
import org.irex.forsah.service.dto.charts.RadarIndicator;
import org.irex.forsah.service.dto.charts.ChartLegend;
import org.irex.forsah.service.dto.charts.Series;
import org.irex.forsah.service.dto.charts.xAxis;
import org.irex.forsah.service.interfaces.ChartsService;
import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class ChartsServiceImpl implements ChartsService {
    public static final String CATEGORY = "category";
    public static final String BAR = "bar";
    public static final String RADAR = "radar";
    private final ReplyDetailsRepository replyDetailsRepository;
    private final QuestionRepository questionsRepository;

    public ChartsServiceImpl(ReplyDetailsRepository replyDetailsRepository, QuestionRepository questionsRepository, UserService userService) {
        this.replyDetailsRepository = replyDetailsRepository;
        this.questionsRepository = questionsRepository;
    }

    @Override
    @Before(value = "execution(* org.irex.forsah.service.ChartsServiceImpl.getRadarChart(..))", argNames = "filter")
    public RadarChartDTO getRadarChart(ForsahFilter filter) {
        RadarChartDTO radar = new RadarChartDTO();
        List<Question> questions = questionsRepository.findAll();
        List<Object[]> result = replyDetailsRepository.findAllScores(filter.getSelectedInstitutions(), filter.getSelectedYears());
        Set<QueryResult> queryResults = new LinkedHashSet<>();
        assert result != null;
        extracted(result, questions, queryResults);

        Map<String, Set<SeriesData>> institutionDataMap = new LinkedHashMap<>();
        Set<RadarIndicator> indicators = new LinkedHashSet<>();
        ChartLegend legend = new ChartLegend();
        Set<Series> seriesList = new LinkedHashSet<>();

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
                SeriesData rData = new SeriesData();
                rData.getValue().add(value);
                rData.setName(institution);
                Set<SeriesData> newSeriesDataSet = new LinkedHashSet<>();
                newSeriesDataSet.add(rData);
                institutionDataMap.put(institution, newSeriesDataSet);
            }

            /* Add the institution name to chart the legend*/
            legend.getData().add(institution);
        }

        /* Create a RadarSeries for each institution and add it to the seriesList */
        for (Map.Entry<String, Set<SeriesData>> entry : institutionDataMap.entrySet()) {
            String institution = entry.getKey();
            Set<SeriesData> rData = entry.getValue();
            Series rSeries = new Series();
            rSeries.setName(institution);
            rSeries.setType(RADAR);
            rSeries.setData(rData);
            seriesList.add(rSeries);
        }

        radar.setSeries(seriesList);
        radar.setIndicators(indicators);
        radar.setLegend(legend);
        return radar;

    }

    private static void extracted(List<Object[]> result, List<Question> questions, Set<QueryResult> queryResults) {
        for (Object[] row : result) {
            String section = "";
            String str = row[1].toString();
            int firstSlash = str.indexOf("/");
            int secondSlash = str.indexOf("/", firstSlash + 1);
            String rootPath = str.substring(0, secondSlash);
            Optional<Question> matchingQuestion = questions.stream()
                .filter(question -> question.getKoboXPath().equalsIgnoreCase(rootPath)).findFirst();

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
    }

    @Override
    public BarChartDTO getBarChart(ForsahFilter filter) {
        List<Question> questions = questionsRepository.findAll();
        List<Object[]> result = replyDetailsRepository.findBarChartScores();
        Set<QueryResult> queryResults = new LinkedHashSet<>();
        for (Object[] row : result) {
            String section = "";
            String rootPath = row[0].toString();
            Optional<Question> matchingQuestion = questions.stream()
                .filter(question -> question.getKoboXPath().equalsIgnoreCase(rootPath)).findFirst();

            if (matchingQuestion.isPresent()) {
                section = matchingQuestion.orElseThrow().getQuestion();
            }

            QueryResult queryResult = new QueryResult(row[1].toString(), row[0].toString(), row[2].toString(), section);
            queryResults.add(queryResult);
        }

        Map<String, List<QueryResult>> groupedBySection = queryResults.stream()
            .collect(Collectors.groupingBy(QueryResult::getInstitution))
            .entrySet().stream()
            .sorted(Map.Entry.comparingByKey(Comparator.comparing(key -> key.split(":")[0])))
            .collect(Collectors.toMap(
                Map.Entry::getKey,
                Map.Entry::getValue,
                (oldValue, newValue) -> oldValue,
                LinkedHashMap::new
            ));

        BarChartDTO barChartDTO = new BarChartDTO();
        xAxis xAxis = new xAxis();
        xAxis.setType(CATEGORY);
        for (Map.Entry<String, List<QueryResult>> entry : groupedBySection.entrySet()) {
            Series series = new Series();
            series.setName(entry.getKey());
            series.setType(BAR);
            List<QueryResult> values = entry.getValue();
            SeriesData seriesData = new SeriesData();
            seriesData.setName(entry.getKey());
            for (QueryResult queryResult : values) {
                seriesData.getValue().add(Integer.valueOf(queryResult.getReplyTxt()));
                xAxis.getData().add(queryResult.getMatchingQuestion());
            }
            series.getData().add(seriesData);
            barChartDTO.getSeries().add(series);
            Set<QueryResult> drillResults = new LinkedHashSet<>();
            List<Object[]> drill = replyDetailsRepository.findReplyInstitutionName(entry.getKey());
            extracted(drill, questions, drillResults);
            BarChartDrillDown drillDown = new BarChartDrillDown();
            List<String> matchingQuestions = drillResults.stream()
                .map(QueryResult::getMatchingQuestion)
                .toList();
            drillDown.setxAxis(new xAxis(CATEGORY, new LinkedHashSet<>(matchingQuestions)));

            List<Integer> replyTxtsAsIntegers = drillResults.stream()
                .map(QueryResult::getReplyTxt)
                .map(Integer::valueOf)
                .toList();

            SeriesData drillSeriesData = new SeriesData();
            drillSeriesData.getValue().addAll(replyTxtsAsIntegers);
            drillSeriesData.setName(entry.getKey());
            drillDown.setSeries(List.of(new Series(entry.getKey(), BAR, Set.of(drillSeriesData))));
            barChartDTO.getDrillDowns().add(drillDown);
        }
        xAxis.sortData();
        barChartDTO.setxAxis(xAxis);
        return barChartDTO;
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

