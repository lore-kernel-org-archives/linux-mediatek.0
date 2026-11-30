Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D59606A68F
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 13:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kr/tsn4O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQJmP0rj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=; b=Kr/tsn4O2b+AvM
	aK37cHSfoaTZti06iMuFwXUt1v0kc2rUtWdI9PMa3PW7SKdLRrmieACz24M+sqQpAXVVQ67efRFeG
	McTnSmtGElSIc94APwEj53LMvWOPNPyWbjh12MLd2P5XdJWU/pgPYIXC4hDF3IAZEm7ij/IKURZrR
	+dd375typYaAs4IRv/p5HT7wdlJW5QP6uxToCEvDSDMDvXTMa4ZmK7AwICq8rd544nNO0IlQv15K6
	wStuk+tEYB6jmp4qCCc1pYPx4onZ45fTW34qKFtscGZ4tzo4UL/dWrqm3lmu7zPvETPkex2Uu4YQe
	so5E/2XxdwpTaThlSFaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17o-00000004dKy-0M8B;
	Mon, 30 Nov 2026 13:08:56 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17g-00000004dGs-0Qxy
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 13:08:50 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f02ee04378so81482575ad.1
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 05:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044127; x=1796648927; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
        b=ZQJmP0rjJhsBFbaILZPvxDD8CqDzkZN4WDZA6keZVDOLEEEc9uzV0rCGll8EmNnBLe
         yGNo+vIbHYU6mup0wHfRb7JgV1foFxCSJm6VJ/3vWJAUHjX/uIrXh4ffFcVWV6Xb688L
         8AHe+FFT3u4hPkYDorCCzo4JmyPwrpdq4kyDlhlojDvfyEyqSUXuPVMWvmHUSrFxGEqx
         20wYYCkKevl1Jp3Vmp7HbukfFvkXE42Rg7Q2PR2lKwvGrxYOv7oWIO9riwGZLsox3z8b
         qTls3xfHU8YwhGGY0euxW+/FOr4tesuevhOeK3gUku1uUlUTivz425I5Jy7dNgh+nHpx
         nyIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044127; x=1796648927;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
        b=rmVCuTVwZ46Ia5Ueofq65LT7EOyptOj0uOlP3HaCwBU647a6ZhlB3dXmUg18zr3cg6
         x6397z5xIjtmIJcKOpUOujjA7Hm78+lDbWp1pQwoYkpq6gPOzvBVmwMlikbjEJ4GeIvR
         nrjyweelVBFGnNdUspI+tnPlZrd0FrYw8QGngZ1q3wRvVe8Yp9yNSlZEXdqtkaXIWdeR
         HfkJvUTaCwOB0HfiNC4eKQiLq3wjaxmxTkII8slweOQMojJ8xrxnj5Z5TFOnCpabRI65
         DGpEEos3DjQO9v8bYYk79SuNFyzvQJU003Aq7KJ2GyXJzHhu/Yp/WJvbxrWEQaCQ8UmS
         BASA==
X-Forwarded-Encrypted: i=1; AL+hErGmZd0YWq4IVn0xg+TJfj707FLnGx5L7oSviRE1J2daNH9jB4TFxwWBf7CiAmeBEReAPnzWSIzQkzLvEcuLcg==@lists.infradead.org
X-Gm-Message-State: APuU4Z95ClgERM8S/NUvvyJ1AdIfjtwnNV3A1xSL3uh1RC9i5eiMt3ZU
	2KHS1eva2rZ+m1M56cff7Oyol2HCrpF62DV2K2uhF8vCY6b8eguTCK155VnsbP27
X-Gm-Gg: AZFdTZfWVWpYi4g7hbHmS8U2GdCUQcfx66D43sSFaqeiCgz8KezyC0/qWaTv+ZpRYfU
	1DVvPy1eUnWAM55nLnFUqKhFBcQCtR049M2g+cLr81C8htxcIgSVNfiCIzdAChKRN9JIiBCMH+P
	POX+RhpLjrDC0B8/dLdr5K1mA0pfVlhYKPc5+/yTqAGDaCvQgaaczv8X1PyxI5ff3v4M8m9fAvD
	INUixRVZvIyW5kcUeCXjDouOtBMchrUn3SrO45BxAmvOwkmZwp+ZBCBxKa6szkb7/TxgWDwjH/Y
	A95kdD+cZnNCL4qiiEQTiwG9a7OVmXGJCY4hW6HXaGPNUkLIfFPGZI2btwE+9mzSaDQSXVXPvpT
	em6TuiGHYO2RgbfV4bbSbMF/JnCXtfXHST6egDFqWMFYzhmbuPh6nFokVZLilQY7orU/ZPxD1V9
	/OU0MZvosYFJltrH7v4j6HjzB5dOZVcL3nVp9hsTlkAAMe/DDEQqINmidi6pYQdQhRZK35+58sk
	Y3KV49KijVGGI3UvK1Ty3cN83axsvIhb4aZrpsUMjtAOEvryLEMnJQBih0w9Qvooj9jzv4wzLc8
	dOr6Uyejf7KTmIJ4VymaR8a9T+O7cFVJcSh2TgVay3dyYDIALWydLEzcKwtszD53
X-Received: by 2002:a17:902:ea01:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f03f1cf4f1mr351370515ad.13.1796044126555;
        Mon, 30 Nov 2026 05:08:46 -0800 (PST)
Received: from [192.168.1.102] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm166861755ad.22.2026.11.30.05.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:08:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: ethernet: mtk_wed: fix double free in
 mtk_wed_rx_reset
From: Zhi-Jun You <hujy652@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: hujy652@gmail.com, nbd@nbd.name, lorenzo@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, sujuan.chen@mediatek.com, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 sashiko-bot@kernel.org, stable@vger.kernel.org
In-Reply-To: <179586936991.3135.11080392761968621173@kernel.org>
References: <20261127-doublefree-v2-1-c0c6d3da3b52@gmail.com>
 <179586936991.3135.11080392761968621173@kernel.org>
Date: Mon, 30 Nov 2026 21:08:28 +0800
Message-Id: <179604410831.6583.1651714186941522401.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044129; l=5595;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=kRKv2nWqxY1EwVGsy0m5Jb25KLbbWfDQRrb7PoT5OMQ=;
 b=8UUO1T1nF6O4NwXIi6ivqYXoODlUA7psbva6Kdm3mdGIUObMSwlqLMxuHl0+1YAfLJ9Y4VQrL
 c9zfF5QAoiAAfIkSRJdRvp3ETruQqmNfdJbGmYF4HEjDi/zD+LZcs7N
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050848_157417_6944D8D0 
X-CRM114-Status: GOOD (  32.06  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-28 12:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message describes a different bug from the one the
>   new `dev->rx_buf_ring.desc = NULL` line fixes, and the only Fixes: tag…
> 
> Pre-existing issues:
> - [Medium] mtk_wed_rx_reset() frees the RX buffer-manager resources only
>   on full success.
> 
> --
> 
> net: ethernet: mtk_wed: fix double free in mtk_wed_rx_reset
> 
> mtk_wed_free_rx_buffer() already calls mtk_wed_hwrro_free_buffer(), so
> this patch removes the second mtk_wed_hwrro_free_buffer() call in
> mtk_wed_rx_reset(). It also sets dev->rx_buf_ring.desc, dev->hw_rro.desc
> and dev->hw_rro.pages to NULL after they are freed, so the existing NULL
> checks work.
> 
> Link: https://sashiko.dev/#/map/216156
> 
> > diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
> > index 0bae252477987..0f215dd3d2d44 100644
> > --- a/drivers/net/ethernet/mediatek/mtk_wed.c
> > +++ b/drivers/net/ethernet/mediatek/mtk_wed.c
> 
> [ ... ]
> 
> > @@ -896,6 +898,7 @@ mtk_wed_free_rx_buffer(struct mtk_wed_device *dev)
> >  	dev->wlan.release_rx_buf(dev);
> >  	dma_free_coherent(dev->hw->dev, dev->rx_buf_ring.size * sizeof(*desc),
> >  			  desc, dev->rx_buf_ring.desc_phys);
> > +	dev->rx_buf_ring.desc = NULL;
> 
> [Severity: Medium]
> Does this line fix an older bug than the one the Fixes: tag names?
> 
> The commit message describes the duplicated mtk_wed_hwrro_free_buffer()
> call. Removing that call is enough to fix that bug. The only tag is:
> 
>     Fixes: 1543b8ff02f0 ("net: ethernet: mtk_wed: add wed 3.0 reset support")
> 
> The stale rx_buf_ring.desc pointer goes back further, to b08134c6e109
> ("net: ethernet: mtk_wed: add mtk_wed_rx_reset routine"). That commit added
> the mtk_wed_free_rx_buffer() call at the end of mtk_wed_rx_reset() and
> moved mtk_wed_rx_buffer_alloc() into mtk_wed_start(). It also affects WED
> v2 (MT7986/MT7915).
> 
> Before this patch, rx_buf_ring.desc stays dangling after a reset until the
> next successful mtk_wed_start(). There are two ways the restart can be
> skipped.
> 
> The first is mt7915_dma_start() with wed_reset=true returning early:
> 
> drivers/net/wireless/mediatek/mt76/mt7915/dma.c:mt7915_dma_start() {
>     ...
> 		ret = mt7915_mcu_wed_enable_rx_stats(dev);
> 		if (ret)
> 			return ret;
> 
> 		mtk_wed_device_start(&dev->mt76.mmio.wed, wed_irq_mask);
>     ...
> }
> 
> The second is mtk_wed_start() bailing out when dma_alloc_coherent() fails
> in mtk_wed_rx_buffer_alloc().
> 
> In either case, a later detach runs the free path again on the stale
> pointer:
> 
> __mtk_wed_detach()
>   mtk_wed_free_rx_rings()
>     mtk_wed_free_rx_buffer()
>       dev->wlan.release_rx_buf(dev);
>       dma_free_coherent(..., desc, ...);
> 
> With only 1543b8ff02f0 tagged, would stable trees that have b08134c6e109
> but not the hwrro code (such as 6.6.y) miss this part of the fix?
> 
> Would it make sense to add a Fixes: tag for b08134c6e109 and describe the
> reset->detach double free in the commit message?
> 
> Also, the commit message says dev->hw_rro.page, but the field is
> dev->hw_rro.pages.
ACK, I will update the commit message and fix tag.

Best regard,
Zhi-Jun

pw-bot: cr
> 
> >  
> >  	mtk_wed_hwrro_free_buffer(dev);
> >  }
> > @@ -1722,7 +1725,6 @@ mtk_wed_rx_reset(struct mtk_wed_device *dev)
> >  				   false);
> >  	}
> >  	mtk_wed_free_rx_buffer(dev);
> > -	mtk_wed_hwrro_free_buffer(dev);
> >  
> >  	return 0;
> >  }
> 
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch.
> mtk_wed_rx_reset() only reaches mtk_wed_free_rx_buffer() if every step
> succeeds. Both mtk_wed_mcu_send_msg() state change calls return early on
> error:
> 
> 	ret = mtk_wed_mcu_send_msg(wo, MTK_WED_MODULE_ID_WO,
> 				   MTK_WED_WO_CMD_CHANGE_STATE, &val,
> 				   sizeof(val), true);
> 	if (ret)
> 		return ret;
> 
> mtk_wed_reset_dma() then ignores the return value:
> 
> 	if (mtk_wed_get_rx_capa(dev))
> 		mtk_wed_rx_reset(dev);
> 
> After that, the WLAN reset flow calls mtk_wed_device_start() again. On
> mt7915 this goes through
> mt7915_dma_reset()->mt7915_dma_enable()->mt7915_dma_start().
> 
> mtk_wed_start() always calls mtk_wed_rx_buffer_alloc(). That function
> overwrites the live pointers without releasing them first:
> 
> 	dev->rx_buf_ring.desc = desc;
> 	dev->rx_buf_ring.desc_phys = desc_phys;
> 	dev->wlan.init_rx_buf(dev, dev->wlan.rx_npkt);
> 
> mtk_wed_hwrro_buffer_alloc() overwrites dev->hw_rro.pages and
> dev->hw_rro.desc in the same way.
> 
> If a firmware message fails during SER recovery, can this leak the old
> rx_buf_ring coherent ring? The same question applies to the hw_rro mapped
> pages, page_list and coherent ring, and to the RX buffers taken by the
> first init_rx_buf() call.
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-doublefree-v2-1-c0c6d3da3b52%40gmail.com
> 
> 



