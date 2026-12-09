package com.ndedu.backend.service;


import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.entity.FoodCategory;
import com.ndedu.backend.entity.FoodInfo;
import com.ndedu.backend.exception.BusinessException;
import com.ndedu.backend.mapper.FoodCategoryMapper;
import com.ndedu.backend.mapper.FoodInfoMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class FoodInfoService {
    @Autowired
    private FoodInfoMapper foodInfoMapper;

    @Autowired
    private FoodCategoryMapper foodCategoryMapper;

    public Page<FoodInfo> list(
            Page<FoodInfo> page,
            String keyword,
            String categoryId
    ) {

        //构建查询条件
        LambdaQueryWrapper<FoodInfo> queryWrapper = new LambdaQueryWrapper<>();
        //根据关键字查询
        if (StringUtils.hasText(keyword)) {
            queryWrapper.like(FoodInfo::getFoodName, keyword);
        }
        //根据分类id查询
        if (categoryId != null) {
            queryWrapper.eq(FoodInfo::getCategoryId, Long.parseLong(categoryId));
        }
        queryWrapper.orderByAsc(FoodInfo::getId);
        //分页查询
        Page<FoodInfo> result = foodInfoMapper.selectPage(page, queryWrapper);

        //填充分类名称
        result.getRecords().forEach(this::fillCategoryName);

        return result;
    }

    public void addFood(FoodInfo food){
      long count = foodInfoMapper.selectCount(new LambdaQueryWrapper<FoodInfo>()
                .eq(FoodInfo::getFoodName, food.getFoodName()));
        if(count>0){
            throw new BusinessException("食材名称已存在");
        }
        foodInfoMapper.insert(food);
    }

    public void updateFood(FoodInfo food){
        long count = foodInfoMapper.selectCount(new LambdaQueryWrapper<FoodInfo>()
                .eq(FoodInfo::getFoodName, food.getFoodName())
                .eq(FoodInfo::getId, food.getId())
        );
        if(count>0){
            throw new BusinessException("食材名称已存在");
        }
        foodInfoMapper.updateById(food);
    }

    public FoodInfo getDetail(Long id){
        FoodInfo foodInfo = foodInfoMapper.selectById(id);
        if(foodInfo==null){
            throw new BusinessException("食材不存在");
        }
        fillCategoryName(foodInfo);
        return foodInfo;
    }


    public void deleteFood(Long id){
        foodInfoMapper.deleteById(id);
    }

    //填充分类名称
    private void fillCategoryName(FoodInfo foodInfo) {
        if (foodInfo.getCategoryId() != null) {
            FoodCategory category = foodCategoryMapper.selectById(foodInfo.getCategoryId());
            if (category != null) {
                foodInfo.setCategoryName(category.getCategoryName());
            }
        }
    }
}
