package com.shdc.article.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.shdc.article.mapper.ArticleMapper;
import com.shdc.article.domain.Article;
import com.shdc.article.service.IArticleService;

/**
 * 文章发布Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-05-25
 */
@Service
public class ArticleServiceImpl implements IArticleService 
{
    @Autowired
    private ArticleMapper articleMapper;

    /**
     * 查询文章发布
     * 
     * @param articleId 文章发布主键
     * @return 文章发布
     */
    @Override
    public Article selectArticleByArticleId(Long articleId)
    {
        return articleMapper.selectArticleByArticleId(articleId);
    }

    /**
     * 查询文章发布列表
     * 
     * @param article 文章发布
     * @return 文章发布
     */
    @Override
    public List<Article> selectArticleList(Article article)
    {
        return articleMapper.selectArticleList(article);
    }

    /**
     * 新增文章发布
     * 
     * @param article 文章发布
     * @return 结果
     */
    @Override
    public int insertArticle(Article article)
    {
        return articleMapper.insertArticle(article);
    }

    /**
     * 修改文章发布
     * 
     * @param article 文章发布
     * @return 结果
     */
    @Override
    public int updateArticle(Article article)
    {
        return articleMapper.updateArticle(article);
    }

    /**
     * 批量删除文章发布
     * 
     * @param articleIds 需要删除的文章发布主键
     * @return 结果
     */
    @Override
    public int deleteArticleByArticleIds(Long[] articleIds)
    {
        return articleMapper.deleteArticleByArticleIds(articleIds);
    }

    /**
     * 删除文章发布信息
     * 
     * @param articleId 文章发布主键
     * @return 结果
     */
    @Override
    public int deleteArticleByArticleId(Long articleId)
    {
        return articleMapper.deleteArticleByArticleId(articleId);
    }
}
