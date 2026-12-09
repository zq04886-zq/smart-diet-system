package com.ndedu.backend.controller;


import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.common.Result;
import com.ndedu.backend.entity.RecommendRecord;
import com.ndedu.backend.service.RecommendRecordService;
import lombok.Data;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/recommend/record")
public class RecommendRecordController {

    @Autowired
    private RecommendRecordService recommendRecordService;

    @GetMapping("/today")
    public Result<RecommendRecord> today() {
        Long userId = getCurrentUserId();
        RecommendRecord recommendRecord = recommendRecordService.getTodayRecommend(userId);
        return Result.ok(recommendRecord);
    }

    @PostMapping("/generate")
    public Result<RecommendRecord> aiRecommend() {
        Long userId = getCurrentUserId();
        RecommendRecord recommendRecord = recommendRecordService.genereteRecommendRecord(userId);
        return Result.ok(recommendRecord);
    }

    @PostMapping("/ai")
    public Result<RecommendRecord> aiFeedback(@RequestBody AiRecommendRequest request) {
        Long userId = getCurrentUserId();
        RecommendRecord recommendRecord = recommendRecordService.aiGenerateRecommend(userId, request.getUserRequest());
        return Result.ok(recommendRecord);
    }

    @PostMapping("/feedback")
    public Result<?> feedback(@RequestBody FeedbackRequest request) {
        Long userId = getCurrentUserId();
        String feedback = request.getFeedback();
        Long recordId = request.getRecordId();
        recommendRecordService.feedback(userId, feedback, recordId);
        return Result.ok("反馈成功");
    }

    @GetMapping("/list")
    public Result<Page<RecommendRecord>> list(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String date,
            @RequestParam(required = false) String source
    ) {
        Page<RecommendRecord> page = new Page<>(pageNum, pageSize);
        Page<RecommendRecord> recommendRecordPage = recommendRecordService.listRecords(page, date, source);
        return Result.ok(recommendRecordPage);
    }

    @GetMapping("/my")
    public Result<Page<RecommendRecord>> myRecords(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String date
    ){
        Long userId = getCurrentUserId();
        Page<RecommendRecord> page = new Page<>(pageNum, pageSize);
        Page<RecommendRecord> recommendRecordPage = recommendRecordService.listMyRecords(page, userId, date);
        return Result.ok(recommendRecordPage);
    }


    //获取用户id
    private Long getCurrentUserId() {
        Object principal = SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        return (Long) principal;
    }

    @Data
    public static class AiRecommendRequest {
        private String userRequest;
    }

    @Data
    public static class FeedbackRequest {
        private String feedback;
        private Long recordId;
    }
}
