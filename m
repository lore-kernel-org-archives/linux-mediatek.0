Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC14606A680
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zLegq2Ap;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cdBs4d66
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:
	From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=; b=zLegq2Ap0TqH24cxu+810nvdal
	CyS7FnjfGdxLMxpCfT28JfBLOkfIKFlVLEe4yWQGuicEd8Hp+TVVmGbENnJohEouRB2lZYsKl8KWp
	4trVMdFFq5u4fFi113jHxFt4s7GZQe4plsu6IDOApUwl60J1GfIdBeT6TRUUW9kgh1+I1M7JAfIi1
	C2Sk3DSDAtHwsnz344Y4umiIfq8P2DXURmETu6ToiEmaiEsjaEcakqoEb9UbD1zI/z5Var2sLlgUN
	9T9mrPza7MRcktpqxqe+ed/v2/WRzDlqipRMR9483LyNTZTsqa/L+P6tABrjPnGQO0Iz35tl/8PjZ
	0IxepAKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxNo-00000000KTR-2TmG;
	Fri, 11 Dec 2026 09:57:44 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxNl-00000000KRp-2p4v
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 09:57:42 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4c7f887ac6bso1340087b6e.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 01:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796983060; x=1797587860; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
        b=cdBs4d66tVJRUj3Swjzu/9DUSFtXt8R/U89xqTPGH051wKf619MuuseVsVK54LSO47
         m2C/9HnWrLUC0rm7cOi0SoYDhHXRIzdo98gWxoMNk/yiApL7GII3XDC7ONsOr5dkWpF7
         a/aYEKho+/cpMh0IoyJ5nB2taW22j8ePp023TXYsfCd4P66AkoSz7t/xaJEKTp/rkf08
         S8BNVMcwDWJgZh8Yb+6EHB81wO4D2kRcUcIZNzfIADxC9UCjSjPFluf7+uYOfkB+76wh
         d6P6lG2XioGdSSdButvXNKMFvHXeqQ8oqx1mvhkDyE+QfMNkV6ZuEBnJaksMB/M0sbcS
         BB8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983060; x=1797587860;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLXy/Ob2EmKUjsjd33BkpTmnJxo+mL6sblcXeEbV60Y=;
        b=n4Djf6k8CAblMgI6bjwsS2XhFQ80QtFxE4KLwhGS1+0aYSVuvq6PpmPkv4C+WCVH4y
         LYVO6NxIY3ObFF2mC1E7bsw0KshHRJreWy7FCu8btcB/hfkpFDDTbkoxKjnT0i3BPN3N
         HDgNvldlU+nOVKD4vbHVm7RHA4dWvP2Xw0M/5arruAlyhQarTDs+x8TT+wSF02ud079H
         wdnFX1edDP8i4dQeNcr4jKYWGKniHoQSxG7kbmrdBJg5TGLNq9osdthEstEQBRtwQAfV
         QLrvCE57oYGQIQuFgYdcBEWN/03Etbm94mUK+vbZC0dsM/yFVlk9NS7TnTq/Fqf9H/Aw
         Rdag==
X-Forwarded-Encrypted: i=1; AL+hErH+qSdZdnlEPz8YGBXfMNXpJaa9oDipodhuBtnLtmY96XtoYBjv5XRHqes8GMmbcK6ROMpaE3eLis7IWfSdCw==@lists.infradead.org
X-Gm-Message-State: AB4q+uG0e+Z/UZpjs/KEW+bQwMDkhioaTNyeiAPHjJr/5vlQPKnYnkPs
	/cM8sMHeEHECSLEHu+sX04hBCZ4M9Odvp5YKhVz8EnFSzluvSPoB1Zg9CbqfAQ0Ut7KPCNG3pwv
	plpI0NoUmHA==
X-Received: from jabhr20.prod.google.com ([2002:a05:6638:7014:b0:624:4c19:b701])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:538f:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57fc6135cd5mr2361142b6e.27.1796983059912; Fri, 11
 Dec 2026 01:57:39 -0800 (PST)
Date: Fri, 11 Dec 2026 17:57:33 +0800
In-Reply-To: <sashiko-outbox-260295@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com> <20261210054845.1646409-2-yidilin@google.com>
 <sashiko-outbox-260295@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211095733.2629239-1-yidilin@google.com>
Subject: Re: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_015741_715957_B3C910B4 
X-CRM114-Status: UNSURE (   8.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Simona Vetter <simona@ffwll.ch>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Matthias Brugger <matthias.bgg@gmail.com>, linux-mediatek@lists.infradead.org, Philipp Zabel <p.zabel@pengutronix.de>, CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Now that I2C_DEFER replies complete instead of timing out, does
> mtk_dp_aux_transfer() turn DP_AUX_I2C_WRITE_STATUS_UPDATE retries back
> into duplicate I2C writes?

Yes, but this is an existing limitation of mtk_dp_aux_transfer(). It has
always cleared DP_AUX_I2C_WRITE_STATUS_UPDATE, so the retry is sent as a
normal I2C write with the full payload. Before this patch, the driver
never saw the I2C_DEFER reply to a write, because that reply only
raises the EDID receive-complete status. The transfer failed with
-ETIMEDOUT instead.

Sending the write status update request correctly depends on how the
controller encodes it. I've asked MediaTek to fix this in a separate
patch, so it stays out of this series.

