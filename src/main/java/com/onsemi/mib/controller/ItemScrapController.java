/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.onsemi.mib.controller;

import com.onsemi.mib.dao.ItemScrapDAO;
import com.onsemi.mib.model.ItemScrap;
import com.onsemi.mib.model.UserSession;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.List;
import java.util.Locale;
import javax.servlet.http.HttpServletRequest;
import com.onsemi.mib.tools.QueryResult;
import java.time.LocalTime;
import javax.servlet.ServletContext;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.MessageSource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * @author zbqb9x
 */
@Controller
@RequestMapping(value = "/scrap")
@SessionAttributes({"userSession"})
public class ItemScrapController {

    private static final Logger LOGGER = LoggerFactory.getLogger(ScrapController.class);
    String[] args = {};

    @Autowired
    private MessageSource messageSource;

    @Autowired
    ServletContext servletContext;
    
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String scrapList(Model model) {
        ItemScrapDAO isdao = new ItemScrapDAO();
//        List<ItemScrap> isList = isdao.getScrapListDetail();
        List<ItemScrap> isList = isdao.getScrapListDetailFlagZero();
        model.addAttribute("scrapList", isList);
        return "scrap/list";
    }
    
    @RequestMapping(value = "/view/{scrapId}", method = RequestMethod.GET)
    public String viewDetails(Model model, @PathVariable("scrapId") String scrapId) {
        ItemScrapDAO itemdao = new ItemScrapDAO();
        ItemScrap scrap = itemdao.getScrapDetailById(scrapId);
        model.addAttribute("scrap", scrap);
        return "scrap/update";
    }
    
    @RequestMapping(value = "/update", method = {RequestMethod.GET, RequestMethod.POST})
    public String updateScrap(
            Model model,
            Locale locale,
            RedirectAttributes redirectAttrs,
            @ModelAttribute UserSession userSession,
            @RequestParam(required = false) String userId,
            @RequestParam(required = false) String fullname,
            @RequestParam(required = false) String email,
            @RequestParam(required = false) String groupId,
            @RequestParam(required = false) String isActive
    ) {
//            redirectAttrs.addFlashAttribute("success", messageSource.getMessage("admin.label.user.update.success", args, locale));
//            redirectAttrs.addFlashAttribute("error", messageSource.getMessage("admin.label.user.update.error", args, locale));
        return "redirect:/scrap/list";
    }

}