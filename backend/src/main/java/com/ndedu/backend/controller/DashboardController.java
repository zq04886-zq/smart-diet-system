package com.ndedu.backend.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.ndedu.backend.common.Result;
import com.ndedu.backend.entity.DietPlan;
import com.ndedu.backend.entity.DietPlanItem;
import com.ndedu.backend.entity.FoodCategory;
import com.ndedu.backend.entity.FoodInfo;
import com.ndedu.backend.entity.RecommendRecord;
import com.ndedu.backend.entity.SysUser;
import com.ndedu.backend.entity.UserHealthProfile;
import com.ndedu.backend.mapper.DietPlanMapper;
import com.ndedu.backend.mapper.DietPlanItemMapper;
import com.ndedu.backend.mapper.FoodCategoryMapper;
import com.ndedu.backend.mapper.FoodInfoMapper;
import com.ndedu.backend.mapper.FoodRecipeMapper;
import com.ndedu.backend.mapper.RecommendRecordMapper;
import com.ndedu.backend.mapper.SysUserMapper;
import com.ndedu.backend.mapper.UserHealthProfileMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/dashboard")
public class DashboardController {

    private static final DateTimeFormatter TREND_DATE_FORMAT =
            DateTimeFormatter.ofPattern("MM-dd");

    @Autowired
    private SysUserMapper sysUserMapper;

    @Autowired
    private FoodInfoMapper foodInfoMapper;

    @Autowired
    private FoodRecipeMapper foodRecipeMapper;

    @Autowired
    private RecommendRecordMapper recommendRecordMapper;

    @Autowired
    private UserHealthProfileMapper userHealthProfileMapper;

    @Autowired
    private FoodCategoryMapper foodCategoryMapper;

    @Autowired
    private DietPlanMapper dietPlanMapper;

    @Autowired
    private DietPlanItemMapper dietPlanItemMapper;

    @GetMapping("/admin/stats")
    public Result<Map<String, Object>> getAdminStats() {
        String dateStr = LocalDate.now().toString();
        Map<String, Object> data = new LinkedHashMap<>();

        data.put("userCount", sysUserMapper.selectCount(null));
        data.put("foodCount", foodInfoMapper.selectCount(null));
        data.put("recipeCount", foodRecipeMapper.selectCount(null));
        data.put("todayRecommendCount", recommendRecordMapper.selectCount(
                recommendationsOn(dateStr)));
        data.put("todayNewUsers", sysUserMapper.selectCount(
                new LambdaQueryWrapper<SysUser>()
                        .apply("DATE(create_time) = {0}", dateStr)));
        data.put("profileCount", userHealthProfileMapper.selectCount(null));

        return Result.ok(data);
    }

    @GetMapping("/admin/charts")
    public Result<Map<String, Object>> getAdminCharts() {
        LocalDate today = LocalDate.now();
        List<Map<String, Object>> recommendTrend = new ArrayList<>(7);

        for (int i = 6; i >= 0; i--) {
            LocalDate date = today.minusDays(i);
            Map<String, Object> point = new LinkedHashMap<>();
            point.put("date", date.format(TREND_DATE_FORMAT));
            point.put("count", recommendRecordMapper.selectCount(
                    recommendationsOn(date.toString())));
            recommendTrend.add(point);
        }

        List<Map<String, Object>> categoryDistribution = new ArrayList<>();
        for (FoodCategory category : foodCategoryMapper.selectList(null)) {
            long count = foodInfoMapper.selectCount(
                    new LambdaQueryWrapper<FoodInfo>()
                            .eq(FoodInfo::getCategoryId, category.getId()));

            if (count > 0) {
                Map<String, Object> entry = new LinkedHashMap<>();
                entry.put("name", category.getCategoryName());
                entry.put("value", count);
                categoryDistribution.add(entry);
            }
        }

        Map<String, Object> data = new LinkedHashMap<>();
        data.put("recommendTrend", recommendTrend);
        data.put("categoryDistribution", categoryDistribution);
        return Result.ok(data);
    }

    @GetMapping("/user/overview")
    public Result<Map<String, Object>> getUserOverview() {
        Long userId = (Long) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        LocalDate today = LocalDate.now();

        List<DietPlan> todayPlans = dietPlanMapper.selectList(
                new LambdaQueryWrapper<DietPlan>()
                        .eq(DietPlan::getUserId, userId)
                        .eq(DietPlan::getPlanDate, today));

        BigDecimal todayCalories = BigDecimal.ZERO;
        long todayFoodCount = 0;
        for (DietPlan plan : todayPlans) {
            List<DietPlanItem> items = dietPlanItemMapper.selectList(
                    new LambdaQueryWrapper<DietPlanItem>()
                            .eq(DietPlanItem::getPlanId, plan.getId()));
            todayFoodCount += items.size();
            for (DietPlanItem item : items) {
                if (item.getCalories() != null) {
                    todayCalories = todayCalories.add(item.getCalories());
                }
            }
        }

        UserHealthProfile profile = userHealthProfileMapper.selectOne(
                new LambdaQueryWrapper<UserHealthProfile>()
                        .eq(UserHealthProfile::getUserId, userId));

        Map<String, Object> data = new LinkedHashMap<>();
        data.put("todayCalories", todayCalories.setScale(0, RoundingMode.HALF_UP));
        data.put("todayPlanCount", todayPlans.size());
        data.put("todayFoodCount", todayFoodCount);
        data.put("hasProfile", profile != null);
        data.put("targetCalories", profile == null || profile.getTargetCalories() == null
                ? BigDecimal.ZERO : profile.getTargetCalories());
        data.put("recommendCount", recommendRecordMapper.selectCount(
                new LambdaQueryWrapper<RecommendRecord>().eq(RecommendRecord::getUserId, userId)));
        data.put("planTotal", dietPlanMapper.selectCount(
                new LambdaQueryWrapper<DietPlan>().eq(DietPlan::getUserId, userId)));
        return Result.ok(data);
    }

    private LambdaQueryWrapper<RecommendRecord> recommendationsOn(String dateStr) {
        return new LambdaQueryWrapper<RecommendRecord>()
                .apply("DATE(create_time) = {0}", dateStr);
    }
}
