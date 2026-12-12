Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C99606A33A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 01:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dqf9K7ft;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqjwSSue
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Content-Type
	:References:In-Reply-To:Subject:Cc:To:From:Reply-To:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=; b=Dqf9K7ft1NtZXWWk9KF3Myy+qm
	ZLi+x8CPI7Gh4Fl0/Xj6GGDTv9QO8rAOHnXG0B+ez7U0yk+KdBAxq1SRNdJWFJA6mukb/G6olz8+/
	GcNTO+3j4gM/wzYJ1DJgLLfUJAlHU7fpYVqoZ9LOJi3tCXsUfOHWnGUP0I3idI5hzVcFedGmUpJ8l
	+6OgDKVnA0vSMO8blmUCMTePx9NfezanmYGmPoU23J/EtTsJ6eZTZs3jYvGCUUUNGTftuHnd0Fxd/
	ST8cAAEu1ggYF3kYuUnU5b55NTht4N2WBBGrIIuYxk1rHpMFs6rYHchSEUGhSWGG2/GLxIy5AL5xM
	o/u4rM4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBZb-00000002HZx-3R9l;
	Sat, 12 Dec 2026 01:06:51 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBZZ-00000002HZF-2ypk
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 01:06:50 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8d1aec63541so907029b3a.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 17:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037609; x=1797642409; darn=lists.infradead.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
        b=FqjwSSuemgHfDFMejarOq61A1ruiAGJaFez9VdsTANuV4yRvqhKyGLBvanxZJ/awdX
         RryIZWmY4ONxmdhMN+zkzpnYQjkkF1xSVn6px3TEF++krbYDdmLK1DymlufeTVI0R/bG
         FI8uiScPPbjdqdviEfK4J07/swks8JuJk57OiITc7oEqgueX4UoNq72t8hpz4SgyOj+K
         //9WVLEx1Q0MVaRrsMFB4MOWsmi6h+/rInGYs/bT608AXzBxsA9tOGRteeMHHLtENQAg
         T2KWe3PtgUeRfmiAhdDMArtORmU8htbm4+h5l5lGNln593PvZD7FETlUhVhKZigu740Z
         NVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037609; x=1797642409;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZxKJhDzh/xiZB5sNIuqtB9xGgWJ3LwfbV+oLKJV3txI=;
        b=jhgG4tSzsSXvN6ufy460aBYLxp241BAWW1tNxnPTTAMzPhCLNsPqHgrymObPfgyTEu
         HaVg/nSROpw0aCJInOkLYB+WXtzE5iuZ138DK3KqdyUL4BsVMCfoEJVielSp/6qU3t7N
         LZj7ODHHL/3Pg79RucliBeVOYrI3NUpWnvkW/AZjtvJpTZ1udt5jpvVmHHlz/A5qi9e8
         7Xcawzv01sx3FiKhCbcvJSD4mECba1RJFwkDdJ/2KT9zmqn/CnRVTsZGaj8jy6zr7Fsz
         AxCD4umozuVEY6SDMtk1lk6gs1tlU8ypR5g1z35yJ+WFaTgO5r5XVjZRLjRhtjrZKQM8
         DvJg==
X-Forwarded-Encrypted: i=1; AL+hErFhsJs9UINeS9H2Q74O1lhtgjj5EMSud8ju/NrgANsADRKgVYzFnOvyJJ+f2aJIt/xH7hR6KYjpajW7IHieSA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGdmObr4Zfc5t9icTB5Tr/KGyyHkiViXtXEYRCDl5d7nltKcVCP
	0EDft41aiVOaB7sqF2WRH21px5czvpP1Bgym2HRgJgIwPueAfTcu5YTH
X-Gm-Gg: AZFdTZc0zcO+fY+05S+jojhmE1eYgkDa178jF+4FFi36EMZA5EWo3MXvoNdS5TAfEwN
	NRr/O68f45GhubD+TZci06LoMYysVB9FJ4rZ70fEAe4VCM/qSp1xL4p2FSk+kXVs3tSmLeC9Ehd
	6Tq3wxq4GxzxS4f1rR2lUXXgJ4VkoDY0IMo07LHUBDX6YA54W8I1FBCwqkfezy3IL7un9xLtHEi
	oqxpVG+tarPFH+2cHp4M+oE3hX89CvCanTgivt2Hu8W5dPeEas1Z2vk7XOOy7ou9OfDAlwYU5dc
	jUICb14lTCzd9SIwJJC1LLkhx8SjAJvUM+rcjnU1P/RBRFWq3ifUH00soMJ3HQw8c8Fz2MRfC5d
	6cstQQkvn+e+aO+0fG/Apwr1DI0Po/QTDYrBvMjGuZ2490VDezk/Tuog+B7aKUMpSj0dPWVaoZp
	3ZlSDtZwX+YXpw2s+zftPfxPEPur29d8x3BnpE3CfIrop6F5kznjMzz9sWDbZgbA7pmGVfJzHZg
	5A+YhEoLQiyjU8wGfLxnXG3GG+CPPn5iTcakCkqdEFohA9g3BLOotJkKTqwmIw4vzfU91UeILYV
	BZllaCcpuuWVPRepZUGvh0Pl2E1pRsTTzhjFgvxbLMYolqscDhvzFN0OHVsX0QzudjJslwnA12W
	IbZEjZeSe/O0yxC26h4uAnNJfGLTq71EmNsq+jPX9/WMzzwkB8JIFsg29isF/
X-Received: by 2002:a17:90b:55cf:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b8ba420f89mr3645585a91.2.1797037608998;
        Fri, 11 Dec 2026 17:06:48 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:f002:185f:e0ac:bf9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm5740862a91.4.2026.12.11.17.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:06:48 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com, Chen-Yu Tsai <wenst@chromium.org>,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: mt6358: fix MT6366 VDRAM2 vosel_mask
In-Reply-To: <20261125234822.94684-1-iasnezhkov@gmail.com>
References: <20261125234822.94684-1-iasnezhkov@gmail.com>
 <CAGXv+5FgDoHPGcSHqMvGKb1R+2me0_JPr3xq_twbw-n693KNHg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Sat, 12 Dec 2026 10:06:43 +0900
Message-ID: <179703760344.238.6076611581715604021@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_170649_751287_D6320689 
X-CRM114-Status: UNSURE (   3.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Mark,

Gentle ping on this one-line fix for MT6366 VDRAM2 vosel_mask, which has
Chen-Yu Tsai's Reviewed-by. Please let me know if anything else is needed.

Best,
Ilia

