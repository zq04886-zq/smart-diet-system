package com.ndedu.backend.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ndedu.backend.entity.FoodRecipeItem;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface FoodRecipeItemMapper extends BaseMapper<FoodRecipeItem> {
    //根据食谱ID查询关联食材关联
    @Select("select ri.*,fi.food_name,fi.calories,fi.protein,fi.fat,fi.carbohydrate  from food_recipe_item ri " +
            "left join food_info fi ON ri.food_id = fi.id " +
            "where ri.recipe_id = #{recipeId}")
    List<FoodRecipeItem> selectRecipeItems(Long recipeId);
}
