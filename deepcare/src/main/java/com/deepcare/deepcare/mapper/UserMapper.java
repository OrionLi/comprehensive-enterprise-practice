package com.deepcare.deepcare.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.deepcare.deepcare.entity.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper extends BaseMapper<User> {
}
