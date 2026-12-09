package com.ndedu.backend.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.ndedu.backend.entity.FoodCategory;
import com.ndedu.backend.entity.FoodInfo;
import com.ndedu.backend.exception.BusinessException;
import com.ndedu.backend.mapper.FoodCategoryMapper;
import com.ndedu.backend.mapper.FoodInfoMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class FoodCategoryService {

    @Autowired
    private FoodCategoryMapper foodCategoryMapper;
    @Autowired
    private FoodInfoMapper foodInfoMapper;

    public List<FoodCategory> tree(){
       //构建查询条件
        LambdaQueryWrapper<FoodCategory> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.orderByAsc(FoodCategory::getSort);
        List<FoodCategory> allList = foodCategoryMapper.selectList(queryWrapper);
        return buildTree(allList,0L);

    }

    public void addCategory(FoodCategory category){
      //排除已存在的分类
        LambdaQueryWrapper<FoodCategory> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(FoodCategory::getId,category.getParentId()!=null?category.getParentId():0)
                .eq(FoodCategory::getCategoryName,category.getCategoryName());
        Long count = foodCategoryMapper.selectCount(queryWrapper);
        if(count>0){
            throw new BusinessException("同级分类下已存在相同名称");
        }
        //插入分类
        foodCategoryMapper.insert(category);

    }

    public void updateCategory(FoodCategory category){
        //校验同级分类下是否有重名
        LambdaQueryWrapper<FoodCategory> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(FoodCategory::getId,category.getParentId()!=null?category.getParentId():0)
                .eq(FoodCategory::getCategoryName,category.getCategoryName())
                .ne(FoodCategory::getId,category.getId());
        Long count = foodCategoryMapper.selectCount(queryWrapper);
        if(count>0){
            throw new BusinessException("同级分类下已存在相同名称");
        }
        foodCategoryMapper.updateById(category);
    }


    public void deleteCategory(Long id){
        //检查是否有子分类或食物关联
        LambdaQueryWrapper<FoodCategory> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(FoodCategory::getParentId,id);
        Long count = foodCategoryMapper.selectCount(queryWrapper);
        if(count>0){
            throw new BusinessException("该分类下有子分类，不能删除");
        }
      Long foodCount =  foodInfoMapper.selectCount(new LambdaQueryWrapper<FoodInfo>()
                .eq(FoodInfo::getCategoryId,id));
        if(foodCount>0){
            throw new BusinessException("该分类下有食物关联，不能删除");
        }
        foodCategoryMapper.deleteById(id);
    }

    //递归处理子分类
    private List<FoodCategory> buildTree(List<FoodCategory> allList,Long parentId){
        List<FoodCategory> tree = new ArrayList<>();
        for (FoodCategory item: allList) {
            if(parentId.equals(item.getParentId())) {
                item.setChildren(buildTree(allList,item.getId()));
                tree.add(item);
            }
        }
        return tree;
    }

    public List<FoodCategory> list(){
        return foodCategoryMapper.selectList(null);
    }
}
