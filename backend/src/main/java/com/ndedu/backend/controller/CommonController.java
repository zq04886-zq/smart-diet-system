package com.ndedu.backend.controller;


import com.ndedu.backend.common.Result;
import com.ndedu.backend.common.ResultCode;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.util.UUID;

@RestController
@RequestMapping("/api/common")
public class CommonController {


    @Value("${file.upload-path}")
    private String uploadPath;

    @PostMapping("/upload")
    public Result<?> upload(@RequestParam("file") MultipartFile file) throws Exception{
        //检查文件是否为空
        if(file.isEmpty()){
            return Result.error(ResultCode.SYSTEM_ERROR.getCode(),"上传文件不能为空",null);
        }
        //获取文件名
        String fileName = file.getOriginalFilename();
        String fileSuffix = fileName!=null?fileName.substring(fileName.lastIndexOf(".")):".png";
        String fName= UUID.randomUUID().toString().replace("-","")+fileSuffix;
        //创建文件目录
        File dir = new File(uploadPath);
        if(!dir.exists()){
            //创建目录
            dir.mkdirs();
        }

        file.transferTo(new File(dir.getAbsoluteFile()+File.separator+fName));
        String url="/uploads/"+fName;
        return Result.ok(url);
    }
}
