package com.ndedu.backend.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.common.Result;
import com.ndedu.backend.entity.FoodRecipe;
import com.ndedu.backend.service.FoodRecipeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/food/recipe")
public class FoodRecipeController {

    @Autowired
    private FoodRecipeService foodRecipeService;

    @GetMapping("/list")
    public Result<Page<FoodRecipe>> list(
            @RequestParam(defaultValue = "1") Integer pageNum,
            @RequestParam(defaultValue = "10") Integer pageSize,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String mealType
    ) {
        Page<FoodRecipe> page = new Page<>(pageNum, pageSize);
        Page<FoodRecipe> result = foodRecipeService.list(page, keyword, mealType);
        return Result.ok(result);
    }

    @PostMapping
    public Result<?> add(@RequestBody FoodRecipe foodRecipe) {
        foodRecipeService.addRecipe(foodRecipe);
        return Result.ok("添加成功");
    }

    @PutMapping
    public Result<?> update(@RequestBody FoodRecipe foodRecipe) {
        foodRecipeService.updateRecipe(foodRecipe);
        return Result.ok("更新成功");
    }

    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) {
        foodRecipeService.deleteRecipe(id);
        return Result.ok("删除成功");
    }

    @GetMapping("/{id}")
    public Result<?> getDetail(@PathVariable Long id) {
        FoodRecipe recipe = foodRecipeService.getById(id);
        return Result.ok(recipe);
    }
}
