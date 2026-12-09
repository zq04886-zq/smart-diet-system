package com.ndedu.backend.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.entity.FoodRecipe;
import com.ndedu.backend.entity.FoodRecipeItem;
import com.ndedu.backend.exception.BusinessException;
import com.ndedu.backend.mapper.FoodRecipeItemMapper;
import com.ndedu.backend.mapper.FoodRecipeMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.util.List;

@Service
public class FoodRecipeService {

    @Autowired
    private FoodRecipeMapper foodRecipeMapper;
    @Autowired
    private FoodRecipeItemMapper foodRecipeItemMapper;


    public Page<FoodRecipe> list(Page<FoodRecipe> page, String keyword, String mealType){
        LambdaQueryWrapper<FoodRecipe> wrapper = new LambdaQueryWrapper<>();
        if(StringUtils.hasText(keyword)){
            wrapper.like(FoodRecipe::getRecipeName,keyword);
        }
        if(StringUtils.hasText(mealType)){
            wrapper.eq(FoodRecipe::getMealType,mealType);
        }
        wrapper.orderByDesc(FoodRecipe::getId);
        return foodRecipeMapper.selectPage(page, wrapper);
    }

    public void addRecipe(FoodRecipe foodRecipe) {
        //名称唯一
        long count = foodRecipeMapper.selectCount(new LambdaQueryWrapper<FoodRecipe>()
                .eq(FoodRecipe::getRecipeName,foodRecipe.getRecipeName()));
        if(count>0){
            throw new BusinessException("食谱名称已存在");
        }
        //新增食谱
        foodRecipeMapper.insert(foodRecipe);
        //保存食材关联
        saveRecipe(foodRecipe.getId(),foodRecipe.getItems());


    }

    //更新食谱
    public void updateRecipe(FoodRecipe foodRecipe) {
        //名称唯一
        long count = foodRecipeMapper.selectCount(new LambdaQueryWrapper<FoodRecipe>()
                .eq(FoodRecipe::getRecipeName,foodRecipe.getRecipeName())
                .ne(FoodRecipe::getId,foodRecipe.getId()));
        if(count>0){
            throw new BusinessException("食谱名称已存在");
        }
        foodRecipeMapper.updateById(foodRecipe);
        //删除旧的食材关联
        foodRecipeItemMapper.delete(new LambdaQueryWrapper<FoodRecipeItem>()
                .eq(FoodRecipeItem::getRecipeId,foodRecipe.getId()));
        //保存新的食材关联
        saveRecipe(foodRecipe.getId(),foodRecipe.getItems());
    }


    //删除食谱
    public void deleteRecipe(Long id) {
        foodRecipeMapper.deleteById(id);
        //删除旧的食材关联
        foodRecipeItemMapper.delete(new LambdaQueryWrapper<FoodRecipeItem>()
                .eq(FoodRecipeItem::getRecipeId,id));
    }

    public FoodRecipe getById(Long id){
        FoodRecipe recipe = foodRecipeMapper.selectById(id);
        if(recipe == null){
            throw new BusinessException("食谱不存在");
        }
        //查询关联食材关联
        List<FoodRecipeItem> items = foodRecipeItemMapper.selectRecipeItems(id);
        recipe.setItems(items);

        //计算总热量
        BigDecimal totalCalories = BigDecimal.ZERO;
        for(FoodRecipeItem item:items){
            if(item.getCalories()!=null && item.getAmount()!=null){
               BigDecimal ratio=item.getAmount().divide(BigDecimal.valueOf(100),4,BigDecimal.ROUND_HALF_UP);
                totalCalories = totalCalories.add(item.getCalories().multiply(ratio));
            }
        }
        recipe.setTotalCalories(totalCalories.setScale(2,BigDecimal.ROUND_HALF_UP));
        return recipe;
    }

    //批量保存食材关联
    public void saveRecipe(Long recipeId, List<FoodRecipeItem> items) {
        if(items!=null&&!items.isEmpty()){
            for(FoodRecipeItem item:items){
                item.setId(null);
                item.setRecipeId(recipeId);
                foodRecipeItemMapper.insert(item);
            }
        }
    }
}
