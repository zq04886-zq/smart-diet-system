package com.ndedu.backend.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.ndedu.backend.DTO.response.UserLoginResponseDTO;
import com.ndedu.backend.common.ResultCode;
import com.ndedu.backend.entity.SysMenu;
import com.ndedu.backend.entity.SysRole;
import com.ndedu.backend.entity.SysUser;
import com.ndedu.backend.entity.SysUserRole;
import com.ndedu.backend.exception.BusinessException;
import com.ndedu.backend.mapper.SysMenuMapper;
import com.ndedu.backend.mapper.SysRoleMapper;
import com.ndedu.backend.mapper.SysUserMapper;
import com.ndedu.backend.mapper.SysUserRoleMapper;
import com.ndedu.backend.utils.JwtUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class SysUserService {

    @Autowired
    private SysUserMapper sysUserMapper;

    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Autowired
    private JwtUtils jwtUtils;

    @Autowired
    private SysMenuMapper sysMenuMapper;

    @Autowired
    private SysUserRoleMapper sysUserRoleMapper;

    public UserLoginResponseDTO login(String username, String password) {
        //构建查询条件
        LambdaQueryWrapper<SysUser> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(SysUser::getUsername, username).eq(SysUser::getPassword, password);
        //调用MP api查询
        SysUser sysUser = sysUserMapper.selectOne(queryWrapper);

        //判断用户是否存在
        if(sysUser==null){
         throw new BusinessException("用户名或密码错误", ResultCode.ERROR.getCode());
        }

        //查询角色
        List<String> roles = sysRoleMapper.selectRoleKeysByUserId(sysUser.getId());
        sysUser.setRoles(roles);
        System.out.println(sysUser);

        //生成JWT令牌
        String token = jwtUtils.generateToken(sysUser.getId(), sysUser.getUsername());
        System.out.println(token);

        //根据用户ID查询菜单
        List<SysMenu> menus = sysMenuMapper.selectMenusByUserId(sysUser.getId());
        //构建菜单树
       List<SysMenu> menuTree = buildMenuTree(menus, 0L);

      UserLoginResponseDTO responseDTO = new UserLoginResponseDTO();
      responseDTO.setMenus(convertMenuToDTO(menuTree));
      responseDTO.setToken(token);
      responseDTO.setUserInfo(convertUserInfoToDTO(sysUser));
      return responseDTO;
    }

    //分页查询用户列表
    public Page<SysUser> listUsers(Page<SysUser> page, String keyword, Integer status) {
        //构建查询条件
        LambdaQueryWrapper<SysUser> queryWrapper = new LambdaQueryWrapper<>();
        //传入keyword
        if(StringUtils.hasText(keyword)){
            queryWrapper.and(
                    w->w.eq(SysUser::getUsername, keyword)
                            .or().like(SysUser::getNickname, keyword)
                    .or().like(SysUser::getPhone, keyword)
            );
        }
        //传入status
        if(status!=null){
            queryWrapper.eq(SysUser::getStatus, status);
        }

        queryWrapper.orderByDesc(SysUser::getCreateTime);

     Page<SysUser> result = sysUserMapper.selectPage(page, queryWrapper);
     //处理用户数据
     result.getRecords().forEach(u->{
             u.setPassword(null);
             u.setRoles(sysRoleMapper.selectRoleKeysByUserId(u.getId()));
             });
     return result;
    }

    public void addUser(SysUser user, String roleKey) {
        //构建查询条件
        LambdaQueryWrapper<SysUser> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(SysUser::getUsername, user.getUsername());
        //调用MP api查询
       Long count = sysUserMapper.selectCount(queryWrapper);
       if(count>0){
           throw new BusinessException("用户名已存在");
       }
       //设置密码
       user.setPassword("123456");
       //插入用户
       sysUserMapper.insert(user);

       //添加角色关联
        assignRole(user.getId(), roleKey);
    }

    //更新用户
    public void updateUser(SysUser user, String roleKey) {
        //查询当前用户
        SysUser sysUser = sysUserMapper.selectOne(new LambdaQueryWrapper<SysUser>().eq(SysUser::getId, user.getId()));
        if (sysUser == null) {
            throw new BusinessException("用户不存在");
        }
        //更新用户信息
        sysUser.setNickname(user.getNickname());
        sysUser.setPhone(user.getPhone());
        sysUser.setEmail(user.getEmail());
        sysUser.setGender(user.getGender());
        sysUser.setStatus(user.getStatus());

        sysUserMapper.updateById(sysUser);
        if(StringUtils.hasText(roleKey)){
            //删除旧角色关联
            sysUserRoleMapper.delete(new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, sysUser.getId()));
            //添加新角色关联
            assignRole(user.getId(), roleKey);
        }
    }

    //删除用户
    public void deleteUser(Long id) {
        //删除用户
        sysUserMapper.deleteById(id);
        //删除用户角色关联
        sysUserRoleMapper.delete(
                new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, id));
    }

    //重置密码
    public void resetPassword(Long id) {
        //查询当前用户
        SysUser sysUser = sysUserMapper.selectById(id);
        if (sysUser == null) {
            throw new BusinessException("用户不存在");
        }
        //重置密码
        sysUser.setPassword("123456");
        sysUserMapper.updateById(sysUser);
    }


    public void upadateProfile(SysUser user) {
       SysUser sysUser = sysUserMapper.selectById(user.getId());
       if (sysUser == null) {
           throw new BusinessException("用户不存在");
       }
       //更新用户信息
       sysUser.setNickname(user.getNickname());
       sysUser.setPhone(user.getPhone());
       sysUser.setEmail(user.getEmail());
       sysUser.setGender(user.getGender());
       sysUser.setAvatar(user.getAvatar());
       sysUserMapper.updateById(sysUser);
    }


    public void changePassword(Long userId, String oldPassword, String newPassword) {
        SysUser sysUser = sysUserMapper.selectById(userId);
        if (sysUser == null) {
            throw new BusinessException("用户不存在");
        }
        if(!oldPassword.equals(sysUser.getPassword())){
            throw new BusinessException("旧密码错误");
        }
        sysUser.setPassword(newPassword);
        sysUserMapper.updateById(sysUser);
    }


    //转换菜单树列表为DTO
    private List<UserLoginResponseDTO.Menu> convertMenuToDTO(List<SysMenu> menus) {
        return menus.stream().map(this::convertSingleMenu).collect(Collectors.toList());
    }

    //递归转换单个菜单
    private UserLoginResponseDTO.Menu convertSingleMenu(SysMenu menus) {
        UserLoginResponseDTO.Menu dto = new UserLoginResponseDTO.Menu();
        dto.setId(menus.getId());
        dto.setMenuName(menus.getMenuName());
        dto.setPath(menus.getPath());
        dto.setComponent(menus.getComponent());
        dto.setIcon(menus.getIcon());
        dto.setSort(menus.getSort());
        dto.setMenuType(menus.getMenuType());
        dto.setPermission(menus.getPermission());
        dto.setVisible(menus.getVisible());
        dto.setStatus(menus.getStatus());
        dto.setCreateTime(menus.getCreateTime());
        dto.setUpdateTime(menus.getUpdateTime());
        //递归转换子菜单
        if(menus.getChildren()!=null){
            dto.setChildren(convertMenuToDTO(menus.getChildren()));
        }
               return dto;
    }


    //处理用户的数据
    private UserLoginResponseDTO.UserInfo convertUserInfoToDTO(SysUser sysUser){
        UserLoginResponseDTO.UserInfo dto = new UserLoginResponseDTO.UserInfo();
        dto.setId(sysUser.getId());
        dto.setUsername(sysUser.getUsername());
        dto.setNickname(sysUser.getNickname());
        dto.setPhone(sysUser.getPhone());
        dto.setEmail(sysUser.getEmail());
        dto.setAvatar(sysUser.getAvatar());
        dto.setGender(sysUser.getGender());
        dto.setStatus(sysUser.getStatus());
        dto.setCreateTime(sysUser.getCreateTime());
        dto.setUpdateTime(sysUser.getUpdateTime());
        dto.setRoles(sysUser.getRoles());
        return dto;

    }

    //构建菜单树
    private List<SysMenu> buildMenuTree(List<SysMenu> menus, Long parentId) {
        return menus.stream()
                //过滤出父菜单
                .filter(m -> parentId.equals(m.getParentId()))
                //递归构建子菜单树
                .peek(m -> m.setChildren(buildMenuTree(menus, m.getId())))
                //根据sort字段排序
                .sorted(Comparator.comparingInt(m->m.getSort()==null?0:m.getSort()))
                //转换为列表
                .collect(Collectors.toList());
    }

    //添加角色关联
    public void assignRole(Long userId, String roleKey) {
        //构建查询条件
        SysRole role = sysRoleMapper.selectOne(new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleKey, roleKey));
        if(role!=null){
          SysUserRole userRole = new SysUserRole();
          userRole.setUserId(userId);
          userRole.setRoleId(role.getId());
          sysUserRoleMapper.insert(userRole);
        }
    }
}
