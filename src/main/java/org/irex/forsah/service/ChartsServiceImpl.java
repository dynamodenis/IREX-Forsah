package org.irex.forsah.service;

import org.aspectj.lang.annotation.Before;
import org.irex.forsah.domain.Question;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.service.dto.ForsahFilter;
import org.irex.forsah.service.dto.charts.BarChartDTO;
import org.irex.forsah.service.dto.charts.BarChartDrillDown;
import org.irex.forsah.service.dto.charts.ChartsQuery;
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
    public static final Integer MAX = 20;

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

        if (filter.getSelectedInstitutions().isEmpty() || filter.getSelectedYears().isEmpty()) {
            throw new IllegalArgumentException("Institutions and years cannot be null or empty");
        }
        Set<RadarIndicator> indicators = new LinkedHashSet<>();
        List<String> indicatorsList = replyDetailsRepository.findAllSubSections();
        for (String indicator : indicatorsList) {
            int firstSlash = indicator.indexOf("/");
            int secondSlash = indicator.indexOf("/", firstSlash + 1);
            String rootPath = indicator.substring(0, secondSlash);
            RadarIndicator radarIndicator = new RadarIndicator();
            Optional<Question> matchingQuestion = questions.stream()
                .filter(question -> question.getKoboXPath().equalsIgnoreCase(rootPath)).findFirst();
            if (matchingQuestion.isPresent()) {
                radarIndicator.setName(matchingQuestion.orElseThrow().getQuestion());
            }
            radarIndicator.setMax(MAX);
            indicators.add(radarIndicator);
        }
        List<Object[]> result = replyDetailsRepository.findAllScores(filter.getSelectedInstitutions(), filter.getSelectedYears());
        Set<ChartsQuery> chartsQuery = new LinkedHashSet<>();
        assert result != null;
        extracted(result, questions, chartsQuery);
        /*
         * If the selected years are more than one, then we need to group the data by years.
         * legends will be the years.
         */
        if (filter.getSelectedYears().size() > 1) {
            return getRadarByYears(chartsQuery, indicators);
        } else {
            ChartLegend legend = new ChartLegend();
            Set<Series> seriesList = new LinkedHashSet<>();
            Map<String, Set<SeriesData>> institutionDataMap = new LinkedHashMap<>();
            for (ChartsQuery entry : chartsQuery) {
                String matchingQuestion = entry.getMatchingQuestion();
                String institution = entry.getInstitution();
                Integer value = Integer.valueOf(entry.getReplyTxt());
                if (institutionDataMap.containsKey(institution)) {
                    institutionDataMap.get(institution).forEach(rData -> {
                        if (rData.getName().equals(institution)) {
                            rData.updateValueForRadar(matchingQuestion, value);
                        }
                    });
                } else {
                    SeriesData rData = new SeriesData(indicators.size());
                    rData.updateValueForRadar(matchingQuestion, value);
                    rData.setName(institution);
                    Set<SeriesData> newSeriesDataSet = new LinkedHashSet<>();
                    newSeriesDataSet.add(rData);
                    institutionDataMap.put(institution, newSeriesDataSet);
                }
                legend.getData().add(institution);
            }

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

    }

    private RadarChartDTO getRadarByYears(Set<ChartsQuery> chartsQuery, Set<RadarIndicator> indicators) {
        RadarChartDTO radarByYears = new RadarChartDTO();
        ChartLegend legend = new ChartLegend();
        Map<Integer, Set<SeriesData>> yearsDataMap = new LinkedHashMap<>();
        Set<Series> seriesList = new LinkedHashSet<>();
        Map<Integer, List<ChartsQuery>> byYears = chartsQuery.stream().collect(Collectors.groupingBy(ChartsQuery::getYear));
        byYears.forEach((year, queries) -> {
            Set<SeriesData> newSeriesDataSet = new LinkedHashSet<>();
            SeriesData rData = new SeriesData(indicators.size());
            for (ChartsQuery entry : queries) {
                String matchingQuestion = entry.getMatchingQuestion();
                Integer value = Integer.valueOf(entry.getReplyTxt());
                rData.updateValueForRadar(matchingQuestion, value);
                rData.setName(year.toString());

            }
            newSeriesDataSet.add(rData);
            yearsDataMap.put(year, newSeriesDataSet);
            legend.getData().add(year.toString());
        });

        for (Map.Entry<Integer, Set<SeriesData>> entry : yearsDataMap.entrySet()) {
            String institution = String.valueOf(entry.getKey());
            Set<SeriesData> rData = entry.getValue();
            Series rSeries = new Series();
            rSeries.setName(institution);
            rSeries.setType(RADAR);
            rSeries.setData(rData);
            seriesList.add(rSeries);
        }

        radarByYears.setSeries(seriesList);
        radarByYears.setIndicators(indicators);
        radarByYears.setLegend(legend);
        return radarByYears;
    }


    private static void extracted(List<Object[]> result, List<Question> questions, Set<ChartsQuery> ChartsQuerys) {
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
            ChartsQuery ChartsQuery;
            if (row.length == 3) {
                ChartsQuery = new ChartsQuery(row[0].toString(), row[1].toString(), row[2].toString(), section);

            } else {
                ChartsQuery = new ChartsQuery(row[0].toString(), row[1].toString(), row[2].toString(), section, (Integer) row[5]);
            }
            ChartsQuerys.add(ChartsQuery);
        }
    }

    @Override
    public BarChartDTO getBarChart(ForsahFilter filter) {
        List<Question> questions = questionsRepository.findAll();

        if (filter.getSelectedInstitutions().isEmpty() || filter.getSelectedYears().isEmpty()) {
            throw new IllegalArgumentException("Institutions and years cannot be null or empty");
        }
        List<Object[]> result = replyDetailsRepository.findBarChartScores(filter.getSelectedInstitutions(), filter.getSelectedYears());
        List<String> sections = replyDetailsRepository.findAllSections();

        Set<ChartsQuery> chartsQueries = new LinkedHashSet<>();
        for (Object[] row : result) {
            String section = "";
            String rootPath = row[0].toString();
            Optional<Question> matchingQuestion = questions.stream()
                .filter(question -> question.getKoboXPath().equalsIgnoreCase(rootPath)).findFirst();

            if (matchingQuestion.isPresent()) {
                section = matchingQuestion.orElseThrow().getQuestion();
            }

            ChartsQuery ChartsQuery = new ChartsQuery(row[1].toString(), row[0].toString(), row[2].toString(), section);
            chartsQueries.add(ChartsQuery);
        }

        Map<String, List<ChartsQuery>> groupedBySection = chartsQueries.stream()
            .collect(Collectors.groupingBy(ChartsQuery::getInstitution))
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
        xAxis.getData().addAll(sections);
        xAxis.setType(CATEGORY);

        for (Map.Entry<String, List<ChartsQuery>> entry : groupedBySection.entrySet()) {
            Series series = new Series();
            series.setName(entry.getKey());
            series.setType(BAR);
            SeriesData seriesData = getData(entry, xAxis);
            series.getData().add(seriesData);
            barChartDTO.getSeries().add(series);
            Set<ChartsQuery> drillResults = new LinkedHashSet<>();
            List<Object[]> drill = replyDetailsRepository.findReplyInstitutionName(entry.getKey());
            extracted(drill, questions, drillResults);
            BarChartDrillDown drillDown = new BarChartDrillDown();
            List<String> matchingQuestions = drillResults.stream()
                .map(ChartsQuery::getMatchingQuestion)
                .toList();
            drillDown.setxAxis(new xAxis(CATEGORY, new LinkedHashSet<>(matchingQuestions)));

            List<Integer> replyTxtsAsIntegers = drillResults.stream()
                .map(ChartsQuery::getReplyTxt)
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

    private static SeriesData getData(Map.Entry<String, List<ChartsQuery>> entry, xAxis xAxis) {
        List<ChartsQuery> values = entry.getValue();
        SeriesData seriesData = new SeriesData(xAxis.getData().size());
        seriesData.setName(entry.getKey());
        for (ChartsQuery ChartsQuery : values) {
            int space = ChartsQuery.getMatchingQuestion().indexOf(" ") + 1;
            int index = Integer.parseInt(ChartsQuery.getMatchingQuestion().substring(space, space + 1));
            seriesData.updateValue(index - 1, Integer.parseInt(ChartsQuery.getReplyTxt()));
        }
        return seriesData;
    }

}

